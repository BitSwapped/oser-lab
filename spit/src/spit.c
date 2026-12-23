#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

#define BUFSIZE 4096

int main(void)
{
	ssize_t bytes_read;
	ssize_t bytes_written;
	ssize_t total_bytes_written;
	char buf[BUFSIZE];

	while ((bytes_read = read(STDIN_FILENO, buf, BUFSIZE)) != 0)
	{
		if (bytes_read < 0)
		{
			perror("Read Error");
			return (1);
		}

		total_bytes_written = 0;
		while (total_bytes_written < bytes_read)
		{
			/*
			 * File descriptor stdout
			 * Offset from the buf pointer to the total amount of bytes written
			 * to write Tell how much bytes left to write
			 */
			bytes_written = write(STDOUT_FILENO, buf + total_bytes_written,
								  (size_t)(bytes_read - total_bytes_written));

			if (bytes_written < 0)
			{
				perror("Write Error");
				return (1);
			}

			total_bytes_written += bytes_written;
		}
	}
	return (0);
}
