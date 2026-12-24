class AgeInValidException : Exception
{
    public string errorMessage;

    public AgeInValidException(string errorMessage)
    {
        this.errorMessage = errorMessage;
    }
}

class CheckVoterEligibility
{
    public void checkAge(int age)
    {
        if (age > 18)
        {
            Console.WriteLine("Your Eligible to vote");
        }
        else
        {
            throw new AgeInValidException("invalid age");
        }
    }

}