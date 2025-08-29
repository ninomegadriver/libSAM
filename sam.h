/*
 *
 * SAM: Software Automatic Mouth
 * A Tiny Speech Synthesizer
 *
 * Ported by Antonio F. Tornisiello from an extensive
 * hard work by Sebastian Macke to a single source and
 * header to be used as a library.
 *
 * Original github (https://github.com/s-macke/SAM) LICENSE STATED:
 *
 * The software is a reverse-engineered version of a software published
 * more than 34 years ago by "Don't ask Software".
 *
 * The company no longer exists. Any attempt to contact the original authors failed.
 * Hence S.A.M. can be best described as Abandonware (http://en.wikipedia.org/wiki/Abandonware)
 *
 * As long this is the case I cannot put my code under any specific open source software license.
 * However the software might be used under the  "Fair Use"
 * act (https://en.wikipedia.org/wiki/FAIR_USE_Act) in the USA.
 *
 * */

#ifndef SAM_H
#define SAM_H
extern void  sam_enablesingmode();
extern void  sam_setpitch(unsigned char _pitch);
extern void  sam_setinput(char *_input);
extern void  sam_setspeed(unsigned char _speed);
extern void  sam_setmouth(unsigned char _mouth);
extern void  sam_setthroat(unsigned char _throat);
extern int   sam_texttophonemes(unsigned char *input);
extern int   SAMMain();
extern char* sam_getbuffer();
extern int   sam_getbufferlength();
#endif
