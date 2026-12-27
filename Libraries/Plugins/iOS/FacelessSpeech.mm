#import <AVFoundation/AVFoundation.h>
static AVSpeechSynthesizer *speaker;
extern "C" void FacelessSpeak(const char *text,float gain) {
    if (!speaker) speaker = [[AVSpeechSynthesizer alloc] init];
    [speaker stopSpeakingAtBoundary:AVSpeechBoundaryImmediate];
    AVSpeechUtterance *u = [AVSpeechUtterance speechUtteranceWithString:[NSString stringWithUTF8String:text]];
    u.voice = [AVSpeechSynthesisVoice voiceWithLanguage:@"ru-RU"];
    u.volume = gain;
    u.rate = AVSpeechUtteranceDefaultSpeechRate * 0.86;
    [speaker speakUtterance:u];
}
extern "C" void FacelessStop() { [speaker stopSpeakingAtBoundary:AVSpeechBoundaryImmediate]; }
extern "C" bool FacelessSpeaking() { return speaker && speaker.isSpeaking; }
