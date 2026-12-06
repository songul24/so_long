NAME = so_long

SRCS = src/main.c src/check_map.c src/check2_map.c\
	src/error.c src/load_images.c src/animation.c\
	src/event.c src/ft_map.c\
	libft/ft_strcmp.c libft/ft_itoa.c\
	libft/ft_strlen.c \
	libft/ft_calloc.c \
	libft/ft_split.c  libft/ft_bzero.c \
       gnl/get_next_line.c \
       gnl/get_next_line_utils.c

OBJS = $(SRCS:.c=.o)

CC = cc
CFLAGS = -Wall -Wextra -Werror

MLX_DIR = ./minilibx-linux
LIBS= -L$(MLX_DIR) -lmlx -lX11 -lXext 

all:$(NAME)

$(NAME): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) $(LIBS) -o $(NAME)

clean:
	rm -f $(OBJS)

fclean: clean
	rm -f $(NAME)

re: fclean all
.SECONDARY:$(OBJS)
.PHONY : all clean fclean re