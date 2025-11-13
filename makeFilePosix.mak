# ============================================
# Makefile para Actividad1/Makefile
# ============================================
CC = gcc
CFLAGS = -Wall -pthread
LDFLAGS = -lrt -lpthread

all: producer consumer

producer: producer.c shared.h
	$(CC) $(CFLAGS) -o producer producer.c $(LDFLAGS)

consumer: consumer.c shared.h
	$(CC) $(CFLAGS) -o consumer consumer.c $(LDFLAGS)

clean:
	rm -f producer consumer *.o


# ============================================
# Makefile para Actividad2/Makefile
# ============================================
CC = gcc
CFLAGS = -Wall -pthread
LDFLAGS = -lpthread

all: posixSincro

posixSincro: posixSincro.c
	$(CC) $(CFLAGS) -o posixSincro posixSincro.c $(LDFLAGS)

clean:
	rm -f posixSincro


# ============================================
# Makefile Principal (raíz del proyecto)
# ============================================
all:
	cd Actividad1 && make
	cd Actividad2 && make

clean:
	cd Actividad1 && make clean
	cd Actividad2 && make clean