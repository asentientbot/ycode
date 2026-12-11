@implementation Settings

+(NSArray<SettingsMapping*>*)mappings
{
	// TODO: implement numeric settings, cases that need reload currently, etc
	
	return @[
		[SettingsMapping mappingWithName:@"Show Line Numbers" getter:@"showLineNumbers" defaultValue:true],
		[SettingsMapping mappingWithName:@"Show Folding Sidebar" getter:@"showCodeFoldingSidebar" defaultValue:false],
		[SettingsMapping mappingWithName:@"Show Minimap (May Need Reload)" getter:@"showMinimap" defaultValue:true],
		[SettingsMapping mappingWithName:@"Show Page Guide" getter:@"showPageGuide" defaultValue:false],
		[SettingsMapping mappingWithName:@"Show Structure Headers" getter:@"showStructureHeaders" defaultValue:true],
		[SettingsMapping mappingWithName:@"Show Invisible Characters (May Need Reload)" getter:@"showInvisibleCharacters" defaultValue:false],
		[SettingsMapping mappingWithName:@"Show Condition on #endif Lines (May Need Reload)" getter:@"showConditionOnEndifLines" defaultValue:true],
		[SettingsMapping mappingWithName:@"Show Scope Guides" getter:@"showScopeGuides" defaultValue:true],
		[SettingsMapping mappingWithName:@"Indent Using Tabs" getter:@"useTabsToIndent" defaultValue:true],
		[SettingsMapping mappingWithName:@"Use Syntax-Aware Indentation" getter:@"useSyntaxAwareIndenting" defaultValue:false],
		[SettingsMapping mappingWithName:@"Close Block Comments" getter:@"autoCloseBlockComment" defaultValue:false],
		[SettingsMapping mappingWithName:@"Close Braces" getter:@"autoInsertClosingBrace" defaultValue:false],
		[SettingsMapping mappingWithName:@"Match Closing Brackets" getter:@"autoInsertOpenBracket" defaultValue:false],
		[SettingsMapping mappingWithName:@"Use Type-Over Delimiters" getter:@"enableTypeOverCompletions" defaultValue:false],
		[SettingsMapping mappingWithName:@"Enclose Selection in Delimiters on Overwrite" getter:@"autoEncloseSelectionInDelimiters" defaultValue:false],
		[SettingsMapping mappingWithName:@"Soft Wrap Lines" getter:@"wrapLines" defaultValue:true],
		[SettingsMapping mappingWithName:@"Trim Trailing Whitespace" getter:@"trimTrailingWhitespace" defaultValue:true],
		[SettingsMapping mappingWithName:@"Suggest Completions" getter:@"autoSuggestCompletions" defaultValue:false]
	];
}

+(NSArray<NSString*>*)mappingNames
{
	return [Settings.mappings valueForKey:@"name"];
}

+(SettingsMapping*)mappingWithName:(NSString*)name
{
	for(SettingsMapping* mapping in Settings.mappings)
	{
		if([mapping.name isEqual:name])
		{
			return mapping;
		}
	}
	
	return nil;
}

+(NSString*)screenKey
{
	CGRect screenRect=NSScreen.mainScreen.frame;
	return [NSString stringWithFormat:@"screen %ld %ld %ld %ld",(long)screenRect.origin.x,(long)screenRect.origin.y,(long)screenRect.size.width,(long)screenRect.size.height];
}

+(NSString*)rectKeyWithPrefix:(NSString*)prefix suffix:(NSString*)suffix
{
	return [NSString stringWithFormat:@"%@ - %@ - %@",prefix,Settings.screenKey,suffix];
}

+(void)saveRect:(CGRect)rect withPrefix:(NSString*)prefix
{
	NSUserDefaults* defaults=NSUserDefaults.standardUserDefaults;
	[defaults setDouble:rect.origin.x forKey:[Settings rectKeyWithPrefix:prefix suffix:@"x"]];
	[defaults setDouble:rect.origin.y forKey:[Settings rectKeyWithPrefix:prefix suffix:@"y"]];
	[defaults setDouble:rect.size.width forKey:[Settings rectKeyWithPrefix:prefix suffix:@"width"]];
	[defaults setDouble:rect.size.height forKey:[Settings rectKeyWithPrefix:prefix suffix:@"height"]];
}

+(CGRect)rectWithPrefix:(NSString*)prefix
{
	NSUserDefaults* defaults=NSUserDefaults.standardUserDefaults;
	CGFloat x=[defaults doubleForKey:[Settings rectKeyWithPrefix:prefix suffix:@"x"]];
	CGFloat y=[defaults doubleForKey:[Settings rectKeyWithPrefix:prefix suffix:@"y"]];
	CGFloat width=[defaults doubleForKey:[Settings rectKeyWithPrefix:prefix suffix:@"width"]];
	CGFloat height=[defaults doubleForKey:[Settings rectKeyWithPrefix:prefix suffix:@"height"]];
	
	if(width<100||height<100)
	{
		return CGRectZero;
	}
	
	return CGRectMake(x,y,width,height);
}

+(void)setProjectRect:(CGRect)rect
{
	[Settings saveRect:rect withPrefix:@"project"];
}

+(CGRect)projectRect
{
	return [Settings rectWithPrefix:@"project"];
}

+(BOOL)showedProjectModeExplanation
{
	return [NSUserDefaults.standardUserDefaults boolForKey:@"showed project mode explanation"];
}

+(void)setShowedProjectModeExplanation:(BOOL)value
{
	[NSUserDefaults.standardUserDefaults setBool:value forKey:@"showed project mode explanation"];
}

+(void)saveDefaultThemes
{
	[Xcode saveThemeWithName:[AppName stringByAppendingString:@" Light"] backgroundColor:AmyLightBackgroundColor highlightColor:AmyLightHighlightColor selectionColor:AmyLightSelectionColor defaultFont:AmyRegularFont defaultColor:AmyLightNormalColor commentFont:AmyItalicFont commentColor:AmyLightMetaColor preprocessorFont:AmyRegularFont preprocessorColor:AmyLightMetaColor classFont:AmyBoldFont classColor:AmyLightTypeColor functionFont:AmyBoldFont functionColor:AmyLightTypeColor keywordFont:AmyBoldFont keywordColor:AmyLightKeywordColor stringFont:AmyBoldFont stringColor:AmyLightStringColor numberFont:AmyBoldFont numberColor:AmyLightNumberColor];
	[Xcode saveThemeWithName:[AppName stringByAppendingString:@" Dark"] backgroundColor:AmyDarkBackgroundColor highlightColor:AmyDarkHighlightColor selectionColor:AmyDarkSelectionColor defaultFont:AmyRegularFont defaultColor:AmyDarkNormalColor commentFont:AmyItalicFont commentColor:AmyDarkMetaColor preprocessorFont:AmyRegularFont preprocessorColor:AmyDarkMetaColor classFont:AmyBoldFont classColor:AmyDarkTypeColor functionFont:AmyBoldFont functionColor:AmyDarkTypeColor keywordFont:AmyBoldFont keywordColor:AmyDarkKeywordColor stringFont:AmyBoldFont stringColor:AmyDarkStringColor numberFont:AmyBoldFont numberColor:AmyDarkNumberColor];
}

+(void)reset
{
	for(SettingsMapping* mapping in Settings.mappings)
	{
		mapping.reset;
	}
	
	Settings.saveDefaultThemes;
	Xcode.themeName=[AppName stringByAppendingString:@" Light"];
	
	Settings.showedProjectModeExplanation=false;
}

+(void)start
{
	if(![NSUserDefaults.standardUserDefaults boolForKey:@"launched"])
	{
		[NSUserDefaults.standardUserDefaults setBool:true forKey:@"launched"];
		
		Settings.reset;
	}
	
	Settings.saveDefaultThemes;
}

+(NSString*)darkColorStringWithString:(NSString*)string alpha:(double)amount
{
	NSArray<NSString*>* bits=[string componentsSeparatedByString:@" "];
	assert(bits.count==3);
	
	NSMutableArray<NSNumber*>* newBits=NSMutableArray.alloc.init.autorelease;
	for(NSString* bit in bits)
	{
		[newBits addObject:@(bit.doubleValue*amount)];
	}
	
	return [newBits componentsJoinedByString:@" "];
}

+(NSString*)lightColorStringWithString:(NSString*)string alpha:(double)amount
{
	NSArray<NSString*>* bits=[string componentsSeparatedByString:@" "];
	assert(bits.count==3);
	
	NSMutableArray<NSNumber*>* newBits=NSMutableArray.alloc.init.autorelease;
	for(NSString* bit in bits)
	{
		[newBits addObject:@(bit.doubleValue*amount+1-amount)];
	}
	
	return [newBits componentsJoinedByString:@" "];
}

+(NSColor*)colorWithString:(NSString*)string
{
	NSArray<NSString*>* bits=[string componentsSeparatedByString:@" "];
	assert(bits.count==3);
	
	CGFloat red=bits[0].doubleValue;
	CGFloat green=bits[1].doubleValue;
	CGFloat blue=bits[2].doubleValue;
	
	CGColorRef cgColor=CGColorCreateGenericRGB(red,green,blue,1);
	NSColor* appkitColor=[NSColor colorWithCGColor:cgColor];
	CFRelease(cgColor);
	
	return appkitColor;
}

+(void)saveAppIcon
{
	CGColorRef backgroundColor=[Settings colorWithString:AmyLightBackgroundColor].CGColor;
	CGColorRef strokeColor=[Settings colorWithString:AmyLightNormalColor].CGColor;
	
	CGRect rect=CGRectMake(0,0,1024,1024);
	
	CGColorSpaceRef space=CGColorSpaceCreateDeviceRGB();
	CGContextRef context=CGBitmapContextCreate(NULL,1024,1024,8,1024*4,space,(CGBitmapInfo)kCGImageAlphaPremultipliedFirst);
	
	CALayer* container=CALayer.layer;
	container.frame=rect;
	CALayer* round=CALayer.layer;
	round.frame=CGRectMake(100,100,824,824);
	round.backgroundColor=backgroundColor;
	round.cornerRadius=186;
	if(@available(macOS 10.15,*))
	{
		round.cornerCurve=kCACornerCurveContinuous;
	}
	round.shadowOpacity=0.25;
	round.shadowRadius=10;
	round.shadowOffset=CGSizeMake(0,-10);
	[container addSublayer:round];
	[container renderInContext:context];
	
	CGContextSetLineJoin(context,kCGLineJoinRound);
	CGContextSetLineWidth(context,32);
	CGContextSetTextDrawingMode(context,kCGTextFillStroke);
	CGContextSetFillColorWithColor(context,NSColor.clearColor.CGColor);
	CGContextSetStrokeColorWithColor(context,strokeColor);
	CGContextSelectFont(context,"Futura-Bold",650,kCGEncodingMacRoman);
	CGContextShowTextAtPoint(context,290,410,"y",1);
	
	CGImageRef image=CGBitmapContextCreateImage(context);
	
	NSURL* url=[NSURL fileURLWithPath:@"icon.png"];
	CGImageDestinationRef destination=CGImageDestinationCreateWithURL((CFURLRef)url,kUTTypePNG,1,NULL);
	CGImageDestinationAddImage(destination,image,NULL);
	CGImageDestinationFinalize(destination);
	
	CFRelease(destination);
	CFRelease(image);
	CFRelease(context);
	CFRelease(space);
}

+(NSData*)terminalColorDataWithString:(NSString*)string
{
	return [NSKeyedArchiver archivedDataWithRootObject:[Settings colorWithString:string] requiringSecureCoding:false error:nil];
}

+(void)saveTerminalThemeWithName:(NSString*)themeName fontName:(NSString*)fontName fontSize:(CGFloat)fontSize textColor:(NSString*)textColor backgroundColor:(NSString*)backgroundColor selectionColor:(NSString*)selectionColor
{
	NSDictionary* theme=@{
		@"type":@"Window Settings",
		@"name":AppName,
		
		@"Font":[NSKeyedArchiver archivedDataWithRootObject:[NSFont fontWithName:fontName size:fontSize] requiringSecureCoding:false error:nil],
		
		@"BackgroundColor":[Settings terminalColorDataWithString:backgroundColor],
		@"SelectionColor":[Settings terminalColorDataWithString:selectionColor],
		@"TextColor":[Settings terminalColorDataWithString:textColor],
		@"TextBoldColor":[Settings terminalColorDataWithString:textColor],
		@"CursorColor":[Settings terminalColorDataWithString:textColor]
	};
	
	assert([theme writeToURL:[NSURL fileURLWithPath:[themeName stringByAppendingString:@".terminal"]] error:nil]);
}

+(void)saveTerminalThemes
{
	[Settings saveTerminalThemeWithName:[AppName stringByAppendingString:@" Light"] fontName:AmyTerminalFont fontSize:AmyTerminalFontSize textColor:AmyLightNormalColor backgroundColor:AmyLightBackgroundColor selectionColor:AmyLightSelectionColor];
	[Settings saveTerminalThemeWithName:[AppName stringByAppendingString:@" Dark"] fontName:AmyTerminalFont fontSize:AmyTerminalFontSize textColor:AmyDarkNormalColor backgroundColor:AmyDarkBackgroundColor selectionColor:AmyDarkSelectionColor];
}

@end
