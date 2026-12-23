/**
 * Name - Say
 * Desc - Echo Clone
 * Author - BitSwapped
 * Status - Completed
 **/

#include <stdio.h>

int main(int argc, char **argv)
{
	int startIndex;

	startIndex = 1;

	while (startIndex < argc)
	{
		printf("%s", argv[startIndex]);
		if (startIndex < argc - 1)
		{
			putchar(' ');
		}
		startIndex++;
	}
	putchar('\n');
	return (0);
}
