#define ScratchWidth 600
#define ScratchHeight 500
#define DefaultProjectWidth 700
#define DefaultProjectHeight 650

#define AmyBaseColor @"0.4 0.3 0.6"

#define AmyLightBackgroundColor @"1 1 1"
#define AmyLightNormalColor AmyBaseColor
#define AmyLightMetaColor [Settings lightColorStringWithString:AmyBaseColor alpha:0.7]
#define AmyLightHighlightColor [Settings lightColorStringWithString:AmyBaseColor alpha:0.1]
#define AmyLightSelectionColor [Settings lightColorStringWithString:AmyBaseColor alpha:0.3]

#define AmyDarkBackgroundColor [Settings darkColorStringWithString:AmyBaseColor alpha:0.2]
#define AmyDarkNormalColor [Settings lightColorStringWithString:AmyBaseColor alpha:0.5]
#define AmyDarkMetaColor [Settings lightColorStringWithString:AmyBaseColor alpha:0.7]
#define AmyDarkHighlightColor [Settings darkColorStringWithString:AmyBaseColor alpha:0.3]
#define AmyDarkSelectionColor [Settings darkColorStringWithString:AmyBaseColor alpha:0.5]

#define AmyLightKeywordColor @"0.7 0 0.7"
#define AmyLightTypeColor @"0.5 0 0.8"
#define AmyLightStringColor @"0.8 0.3 1"
#define AmyLightNumberColor @"0.5 0.3 1"

#define AmyDarkKeywordColor [Settings lightColorStringWithString:AmyLightKeywordColor alpha:0.7]
#define AmyDarkTypeColor [Settings lightColorStringWithString:AmyLightTypeColor alpha:0.7]
#define AmyDarkStringColor [Settings lightColorStringWithString:AmyLightStringColor alpha:0.7]
#define AmyDarkNumberColor [Settings lightColorStringWithString:AmyLightNumberColor alpha:0.7]

#define AmyRegularFont @"SFMono-Regular - 11"
#define AmyItalicFont @"SFMono-RegularItalic - 11"
#define AmyBoldFont @"SFMono-Medium - 11"

#define AmyTerminalFont @"SFMono-Regular"
#define AmyTerminalFontSize 11

@interface Settings:NSObject
@end
