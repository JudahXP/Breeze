const vscode = require('vscode');
const cp = require('child_process');
const fs = require('fs');
const path = require('path');

function activate(context) {
    const config = vscode.workspace.getConfiguration('breeze');
    const candidate = path.resolve(context.extensionPath, '..', 'brz');
    const compiler = config.get('compilerPath') || (fs.existsSync(candidate) ? candidate : 'brz');
    const server = path.isAbsolute(compiler)
        ? cp.spawn(config.get('pythonPath') || 'python3', [compiler,'lsp'])
        : cp.spawn(compiler, ['lsp']);
    const diagnostics = vscode.languages.createDiagnosticCollection('breeze');
    const pending = new Map();
    let serial = 0, buffer = Buffer.alloc(0);
    const send = message => {
        const data = Buffer.from(JSON.stringify({jsonrpc:'2.0',...message}));
        server.stdin.write('Content-Length: '+data.length+'\r\n\r\n');
        server.stdin.write(data);
    };
    function request(method,params) {
        return new Promise(resolve=>{
            const id=++serial;
            pending.set(id,resolve);
            send({id,method,params});
        });
    }
    const range = r => new vscode.Range(r.start.line,r.start.character,r.end.line,r.end.character);
    server.on('error',e=>vscode.window.showErrorMessage('Breeze LSP: '+e.message+'. Set breeze.compilerPath and reload.'));
    server.on('close',()=>{for(const finish of pending.values()) finish(null); pending.clear()});
    server.stderr.on('data',chunk=>console.error(chunk.toString()));
    server.stdin.on('error',e=>console.error(e.message));
    server.stdout.on('data',chunk=>{
        buffer=Buffer.concat([buffer,chunk]);
        while(true) {
            const end=buffer.indexOf('\r\n\r\n');
            if(end<0) return;
            const length=Number(/Content-Length: *(\d+)/i.exec(buffer.subarray(0,end).toString())[1]);
            if(buffer.length<end+4+length) return;
            const msg=JSON.parse(buffer.subarray(end+4,end+4+length).toString());
            buffer=buffer.subarray(end+4+length);
            if(msg.method==='textDocument/publishDiagnostics') {
                diagnostics.set(vscode.Uri.parse(msg.params.uri),msg.params.diagnostics.map(d=>
                    new vscode.Diagnostic(range(d.range),d.message,vscode.DiagnosticSeverity.Error)));
            } else if(pending.has(msg.id)){
                pending.get(msg.id)(msg.result);
                pending.delete(msg.id);
            }
        }
    });
    const sync=(event,d)=>{
        if(d.languageId!=='breeze'||d.uri.scheme!=='file')return;
        const textDocument={uri:d.uri.toString(),version:d.version};
        const params={textDocument};
        if(event==='didOpen')Object.assign(textDocument,{languageId:'breeze',text:d.getText()});
        if(event==='didChange')params.contentChanges=[{text:d.getText()}];
        send({method:'textDocument/'+event,params});
    };
    const query=(method,d,p)=>request('textDocument/'+method,{textDocument:{uri:d.uri.toString()},position:{line:p.line,character:p.character}});
    const selector={language:'breeze',scheme:'file'};
    context.subscriptions.push(diagnostics,{dispose:()=>server.kill()});
    request('initialize',{processId:process.pid,capabilities:{},rootUri:null}).then(result=>{
        if(!result)return;
        send({method:'initialized',params:{}});
        vscode.workspace.textDocuments.forEach(d=>sync('didOpen',d));
        context.subscriptions.push(
            vscode.workspace.onDidOpenTextDocument(d=>sync('didOpen',d)),
            vscode.workspace.onDidChangeTextDocument(e=>sync('didChange',e.document)),
            vscode.workspace.onDidCloseTextDocument(d=>sync('didClose',d)),
            vscode.languages.registerCompletionItemProvider(selector,{
                async provideCompletionItems(d,p){return (await query('completion',d,p)||[]).map(x=>Object.assign(new vscode.CompletionItem(x.label),{detail:x.detail}))}
            },'.'),
            vscode.languages.registerHoverProvider(selector,{
                async provideHover(d,p){const h=await query('hover',d,p);if(h)return new vscode.Hover(h.contents.value)}
            }),
            vscode.languages.registerDefinitionProvider(selector,{
                async provideDefinition(d,p){const loc=await query('definition',d,p);if(loc)return new vscode.Location(vscode.Uri.parse(loc.uri),range(loc.range))}
            })
        );
    });
}
module.exports={activate};
