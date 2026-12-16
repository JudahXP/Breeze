const fs=require('node:fs');
const f_read_file=p=>fs.readFileSync(p,'utf8'), f_write_file=(p,s)=>fs.writeFileSync(p,s);
const f_file_exists=p=>fs.statSync(p,{throwIfNoEntry:false})?.isFile()??false;
const f_args=()=>process.argv.slice(2);
const f_run_command=cmd=>require('node:child_process').spawnSync(cmd,{shell:true,stdio:'inherit'}).status??-1;
