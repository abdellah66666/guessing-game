#!/bin/bash
echo "Welcome to the Guessing Game!"

function count_files {
    find . -maxdepth 1 -type f | wc -l
}

files=$(count_files)

echo "How many files are in the current directory?"
read guess

while [[ $guess -ne $files ]]
do
    if [[ $guess -lt $files ]]
    then
        echo "Your guess is too low. Try again:"
    elif [[ $guess -gt $files ]]
    then
        echo "Your guess is too high. Try again:"
    fi

    read guess
done

echo "Congratulations! You guessed correctly!"
echo "The number of files is $files"
echo "Thank you for playing!"
