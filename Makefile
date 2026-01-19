FOLDER=C:
FOLDER_NAME=\allegro
PATH_ALLEGRO=$(FOLDER)$(FOLDER_NAME)

INCLUDE_ALLEGRO=\include
LIB_ALLEGRO=\lib

ALLEGRO_LIBS=-lallegro -lallegro_image -lallegro_primitives -lallegro_font -lallegro_ttf -lallegro_audio -lallegro_acodec

all: invaders.exe

invaders.exe: invaders.o
	gcc -o invaders.exe invaders.o -L$(PATH_ALLEGRO)$(LIB_ALLEGRO) $(ALLEGRO_LIBS)

invaders.o: invaders.c
	gcc -I $(PATH_ALLEGRO)$(INCLUDE_ALLEGRO) -c invaders.c

clean:
	del *.o
	del *.exe


