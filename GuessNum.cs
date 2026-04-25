int answer = 31;
int guess;

Console.WriteLine("I have a number between 1 and 100.");
Console.WriteLine("Can you guess my number?");

do
{
    Console.Write("Guess: ");
    guess = Int32.Parse(Console.ReadLine());

    if (guess < answer)
        Console.WriteLine("Too low. Try again.");
    else if (guess > answer)
        Console.WriteLine("Too high. Try again.");
    else
        Console.WriteLine("Excellent! Correct guess.");
}
while (guess != answer);
