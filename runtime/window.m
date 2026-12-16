#import <Cocoa/Cocoa.h>
extern void breeze_frame(double dt);
static bool keys[256], active;
static double last;
static NSColor *color(const char *hex) {
  unsigned long value = strtoul(*hex == '#' ? hex + 1 : hex, NULL, 16);
  return [NSColor colorWithSRGBRed:((value >> 16) & 255) / 255.0
                             green:((value >> 8) & 255) / 255.0
                              blue:(value & 255) / 255.0
                             alpha:1];
}
bool window_key(const char *s) {
  if (getenv("BRZ_HEADLESS_FRAMES"))
    return !strcmp(s, "space");
  if (!strcmp(s, "space"))
    return keys[49];
  if (!strcmp(s, "left"))
    return keys[123];
  if (!strcmp(s, "right"))
    return keys[124];
  if (!strcmp(s, "up"))
    return keys[126];
  if (!strcmp(s, "down"))
    return keys[125];
  return keys[128 + (tolower(*s) & 127)];
}
void window_box(double x, double y, double w, double h, const char *hex) {
  if (!active)
    return;
  [color(hex) setFill];
  NSRectFill(NSMakeRect(x, y, w, h));
}
void window_label(const char *s, double x, double y, double size,
                  const char *hex) {
  if (!active)
    return;
  [[NSString stringWithUTF8String:s]
         drawAtPoint:NSMakePoint(x, y)
      withAttributes:@{
        NSFontAttributeName : [NSFont boldSystemFontOfSize:size],
        NSForegroundColorAttributeName : color(hex)
      }];
}
@interface BreezeView : NSView
@end
@implementation BreezeView
- (BOOL)isFlipped {
  return YES;
}
- (BOOL)acceptsFirstResponder {
  return YES;
}
- (void)setKey:(NSEvent *)event down:(BOOL)down {
  if (event.keyCode < 128)
    keys[event.keyCode] = down;
  NSString *text = event.charactersIgnoringModifiers.lowercaseString;
  if (text.length && [text characterAtIndex:0] < 128)
    keys[128 + [text characterAtIndex:0]] = down;
}
- (void)keyDown:(NSEvent *)event {
  if (event.keyCode == 53) {
    [self.window close];
    return;
  }
  [self setKey:event down:YES];
}
- (void)keyUp:(NSEvent *)event {
  [self setKey:event down:NO];
}
- (void)tick:(NSTimer *)timer {
  if (!self.window.visible) {
    [NSApp terminate:nil];
    return;
  }
  if (!self.window.keyWindow)
    memset(keys, 0, sizeof(keys));
  [self setNeedsDisplay:YES];
}
- (void)drawRect:(NSRect)rect {
  double now = NSProcessInfo.processInfo.systemUptime;
  active = true;
  breeze_frame(fmin(.05, now - last));
  active = false;
  last = now;
  static unsigned frames;
  const char *limit = getenv("BRZ_WINDOW_FRAMES");
  if (limit && ++frames >= atoi(limit)) {
    fprintf(stderr,"Cocoa rendered %u frames\n",frames);
    [NSApp terminate:nil];
  }
}
@end
void window_run(void) {
  @autoreleasepool {
    [NSApplication sharedApplication];
    [NSApp setActivationPolicy:NSApplicationActivationPolicyRegular];
    NSRect frame = NSMakeRect(0, 0, 960, 540);
    NSWindow *window = [[NSWindow alloc]
        initWithContentRect:frame
                  styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskClosable
                    backing:NSBackingStoreBuffered
                      defer:NO];
    window.releasedWhenClosed = NO;
    window.title = NSProcessInfo.processInfo.processName;
    BreezeView *view = [[BreezeView alloc] initWithFrame:frame];
    window.contentView = view;
    [window center];
    [window makeKeyAndOrderFront:nil];
    [window makeFirstResponder:view];
    [NSApp activate];
    last = NSProcessInfo.processInfo.systemUptime;
    [NSTimer scheduledTimerWithTimeInterval:1. / 60
                                     target:view
                                   selector:@selector(tick:)
                                   userInfo:nil
                                    repeats:YES];
    [NSApp run];
  }
}

// Cocoa's JSON reader supplies the same primitive to any native program.
char *br_json(const char *data, const char *key) {
  @autoreleasepool {
    NSData *bytes = [NSData dataWithBytes:data length:strlen(data)];
    id obj = [NSJSONSerialization JSONObjectWithData:bytes
                                             options:0
                                               error:NULL];
    for (NSString *name in [[NSString stringWithUTF8String:key]
             componentsSeparatedByString:@"."]) {
      if ([obj isKindOfClass:[NSDictionary class]])
        obj = [obj objectForKey:name];
      else if ([obj isKindOfClass:[NSArray class]] &&
               (NSUInteger)name.integerValue < [obj count])
        obj = [obj objectAtIndex:name.integerValue];
      else
        obj = nil;
    }
    if (!obj || obj == [NSNull null])
      return strdup("");
    if (!strcmp(key, "id") && [obj isKindOfClass:[NSString class]]) {
      NSData *encoded =
          [NSJSONSerialization dataWithJSONObject:obj
                                          options:NSJSONWritingFragmentsAllowed
                                            error:NULL];
      return strndup(encoded.bytes, encoded.length);
    }
    return strdup([[obj description] UTF8String]);
  }
}
