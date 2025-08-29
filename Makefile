CC = gcc

CFLAGS =  -Wall -Werror -Os -DUSESDL `sdl-config --cflags`
LFLAGS = `sdl-config --libs`

all: lib sam speak

%.o: src/%.c
	$(CC) $(CFLAGS) -c $<

lib:
	$(CC) -Wall -Werror -Os -c -fPIC -o sam.o sam.c
	$(CC) -Wall -Werror -Os -shared -o libSAM.so sam.o

sam:
	$(CC) $(CFLAGS) -c main.c
	$(CC) -o SAM main.o $(CFLAGS) $(LFLAGS) -L. -lSAM

speak: lib sam
	@echo "#                                  Fala aí, galera amante dos Pinballs!"
	LD_LIBRARY_PATH=./ ./SAM -phonetic "F AA L AH AH AY5, G AH L EH R AH AH M AH N CH IY D UH S P IH N B AO L Z."
	@echo "#                                  Eu acabei de portar"
	LD_LIBRARY_PATH=./ ./SAM -phonetic "EH UW AH K AH B EY5 DJ IY P OW R T AA R."
	@echo "#                                  o software utilizado"
	LD_LIBRARY_PATH=./ ./SAM -phonetic "UH S AO F T W EH R UW CH IY L IY Z AA5 D UH."
	@echo "#                                  pela Taito do Brasil"
	LD_LIBRARY_PATH=./ ./SAM -phonetic "P EH L AH T AY T OW D UH B R AH Z IY5 UW."
	@echo "#                                  para síntese de voz"

clean:
	rm -rf *.o *.so SAM
