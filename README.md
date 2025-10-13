# GA3 Submission 
## Preface
I want to start by explaining that I installed a small command-line tool called "cheat" from github. This may sound very dubious, but its simply a pre-compiled cheatsheet so I can easily look up command functions in the terminal. For example, I made a cheat sheet for "*" which I can reference as follows: 
```bash 
cheat *
```
I get the output: 
```bash 
## * cannot be used alone, only with a command. commands include ls,mv,cp,rm, etc
# * is a "wildcard" command to select specific files that match the criteria:

# To match files that start with <text>

<cmd>  <text>*

# To match files that end with <text>

<cmd> *<text>

# To match files that contain anywhere in the name <text>

<cmd> *<text>*

#Ex to help:
rm -v *.txt
mv -v *fastq fastq_files/ 
```
I installed this because I originally wanted to make a reference for commands, instead of having to reference the lecture guides every time. I found this on github and decided to give it a try, especially since I can customize it to include my own notes to reference directly in the terminal. I see it as a more user-friendly and customizable version of the `--help` command. Reguardless of what the command output tells me, I plan to only use the commands that we have already gone over in class, although I do hope to potentially learn more using this tool. If you see that there are any issues with me using this tool, please let me know and I will seize to use it immediately. 
https://github.com/cheat/cheat?utm_source=chatgpt.com

## Part A:

3. Inside dir GA3, also create dirs data, scripts and results. This time, we’ll make your dir self-contained, like a typical situation for a research project, by copying some data into it:

   I used the following command:
     
   ```bash
   mkdir data scripts results
   cp -v ../garrigos-data/fastq/ERR10802863* data/
   cp -v ../garrigos-data/meta/metadata.tsv data/
   
    ```
     
   The output was:
     
```
  '../garrigos-data/fastq/ERR10802863_R1.fastq.gz' -> 'data/ERR10802863_R1.fastq.gz'
'../garrigos-data/fastq/ERR10802863_R2.fastq.gz' -> 'data/ERR10802863_R2.fastq.gz'
'../garrigos-data/meta/metadata.tsv' -> 'data/metadata.tsv'

```

4. Initialize a Git repository. Commit to the repo throughout the assignment as you see fit, but at least once for each “Part” of this assignment. Use and commit a .gitignore file as you see fit.

   I used the following command:
     
```bash
 git init
 git add --all
git commit -am "Finsihing Part A, going onto part B"
 ```
    The output was:
     
```
Initialized empty Git repository in /fs/ess/PAS2880/users/bateman139/GA3/.git/
4 files changed, 56 insertions(+)
 create mode 100644 README.md
 create mode 100644 data/ERR10802863_R1.fastq.gz
 create mode 100644 data/ERR10802863_R2.fastq.gz
 create mode 100644 data/metadata.tsv
```

 ### Correction for Part A
 "You didn’t put anything in the .gitignore file and as such also committed
the data and results. We have discussed in the class that it is generally
better not to commit data and results files to the repo." 

a. Removing data and results from repository: 

I had to look this one up because I didn't see it in the lecture notes: 

Input: 
```bash 
git rm --cached -r data/
git rm --cached -r results/
```
Output: 
```bash
rm 'data/ERR10802863_R1.fastq.gz'
rm 'data/ERR10802863_R2.fastq.gz'
rm 'data/metadata.tsv'
rm 'results/metadata.tsv3.txt'
rm 'results/thrid_line.txt'
```

b. Adding results and data to .gitignore: 

Input: 
``` bash 
echo "results/" > .gitignore
echo "data/" >> .gitignore
cat .gitignore
```
output: 
```bash 
results/
data/
```

c. Committing to Github
Input
```bash 
git commit -m "Stop tracking files added by accident (data/ +results/)
```
output: 
```bash 
[main f94cdc0] Stop tracking files added by accident (data/ +results/)
 5 files changed, 24 deletions(-)
 delete mode 100644 data/ERR10802863_R1.fastq.gz
 delete mode 100644 data/ERR10802863_R2.fastq.gz
 delete mode 100644 data/metadata.tsv
 delete mode 100644 results/metadata.tsv3.txt
 delete mode 100644 results/thrid_line.txt
 ```
 (I would push at this point if I was done, but I'll push at the end.)

## Part B: Running two scripts
5. Save the script below as scripts/echo.sh. Look at the below three commands to run the script, and describe what you expect to be the output and why. Then, test the commands and if any output was not as expected, reconcile the differences.

First I made the script file with the command:  

   ``` bash 
touch scripts/echo.sh
   ``` 

This script contains three postional parameters that need to be assigned in order for the command to work. If all three postional paramters (arguments) are met, the script will state `Finished`. 

Running the command: 

   ```bash 
bash scripts/echo.sh Oct07 Oct08
   ```

Has the outcome: 

   ```bash
    Oct07
    Oct08
   scripts/echo.sh: line 6: $3: unbound variable
   ```
   because there was no third argument, the script successfully echoed the first two but an error occured and stopped. 

   Running the following command: 

 ```bash 
      bash scripts/echo.sh Oct07 Oct08 Oct09 Oct10
```
   Had the output: 

   ``` bash
      Oct07
      Oct08
      Oct09
      Finished
   ``` 
   ### Corrected Answer 
   This is not the proper use of the code, as four arguments were put in (Oct07 Oct08 Oct09 Oct10), and only the first three were printed. This is because the the script was only made to process three arguments, not four. If I had only input `Oct07 Oct08 Oct09` this would be the proper use of the script. I'm not sure what I was thinking originally, if I saw the four arguments and only thought it was three, or some how didn't see the `Oct10` argument, but I fee like I understand the concept well and just made a weird mistake.  

   Running: 

   ```bash 
   bash scripts/echo.sh Oct07 Oct08 "Oct09 Oct10"
   ```
   Had the output of: 
   ```bash 
   Oct07
Oct08
Oct09 Oct10
Finished
``` 
The script successfully ran, and "Oct09 Oct10" was not seperated and registered as a single arguent. 

6. Save the script below as scripts/concat.sh. Run it to concatenate the two FASTQ files you copied to data/ earlier. (Input files can remain compressed and therefore, so will the output file be.)

```bash 
touch scripts/concat.sh
```
*Input the script into the file*
```bash 
bash scripts/concat.sh data/ERR10802863_R1.fastq.gz data/ERR10802863_R2.fastq.gz "CC_fstq"
```
Output: 
```bash 
-rw-rw----+ 1 bateman139 PAS2880 42M Oct  4 21:56 CC_fstq
-rw-rw----+ 1 bateman139 PAS2880 21M Oct  2 11:15 data/ERR10802863_R1.fastq.gz
-rw-rw----+ 1 bateman139 PAS2880 22M Oct  2 11:15 data/ERR10802863_R2.fastq.gz
```
The file "CC_fstq" was created and the contents of both fastq files was transfered into it. 
### Correction: 
I should have put my new concat file into results/ instead of my working dir, and I should have added a `fastq.gz` extension to the end. 
Input: 
```bash
bash scripts/concat.sh data/ERR10802863_R1.fastq.gz data/ERR10802863_R2.fastq.gz results/CC_fastq.gz
```
Output:
```bash
-rw-rw----+ 1 bateman139 PAS2880 21M Oct  2 11:15 data/ERR10802863_R1.fastq.gz
-rw-rw----+ 1 bateman139 PAS2880 22M Oct  2 11:15 data/ERR10802863_R2.fastq.gz
-rw-rw----+ 1 bateman139 PAS2880 42M Oct 13 11:52 results/CC_fastq.gz
```

## Part C: A shell script that prints a specific line

7. Write a shell script scripts/printline.sh that accepts two arguments, a file path and a line number, in order to print (not store in a file) the requested line from the specified file. Don’t make the script print anything other than the requested line from the file, and make sure to include the discussed best-practice header lines.

I created the script file with: 
```bash 
touch scritps/printline.sh
```
I input into the script: 
```bash
#!/bin/bash
set -euo pipefail

file="$1"
line_numb="$2"

cat $file | head -n $line_numb | tail -n 1
```

8. Test your script twice by making it print two **different lines** from garrigos-data/meta/metadata.tsv. In one of these tests, redirect the script’s output to an appropriately named file in results.

Running the script the first time to print the second line:
```bash 
bash scripts/printline.sh ../garrigos-data/meta/metadata.tsv 2
```
Prints the second line from the concated file we just created, giving the output:
```bash 
ERR10802882     10dpi   cathemerium
```

Running the script a second time to print the thrid line: 
```bash
bash scripts/printline.sh ../garrigos-data/meta/metadata.tsv 2 > results/thrid_line.txt
cat results/thrid_line.txt
```
output: 
```bash 
ERR10802882     10dpi   cathemerium
```
### Correction: 
I accidentally put `2` instead of `3` and mispelled the file name.

Running the script a second time to print the third line: 
```bash
bash scripts/printline.sh ../garrigos-data/meta/metadata.tsv 3 > results/third_line.txt
cat results/third_line.txt
```
output: 
```bash 
ERR10802875     10dpi   cathemerium
```


9. Run a final test, but now:
- First, store the file name (just metadata.tsv) in one variable and the line number you chose in another.
- Then, use these two variables as the arguments that you give to the script.
- Finally, redirect the script’s output to a file in results whose name includes both the file name and the line number. But instead of simply typing the literal output file name, use the two variables you created again, now to “build” the output file name programmatically. The output file name should not include any spaces.

Changed the script to be: 
```bash
 #!/bin/bash
set -euo pipefail

file="/fs/ess/PAS2880/users/bateman139/garrigos-data/meta/metadata.tsv"
line_numb="3"

cat $file | head -n $line_numb | tail -n 1
```
ran the script with: 
```bash 
bash scripts/printline.sh
```
And got the same output of: 
```bash 
ERR10802875     10dpi   cathemerium
```
To store into the proper file: 
```bash 
bash scripts/printline.sh >results/"$file$line_numb".txt
```
### Correction: 
I was very confused here. To begin, I shouldn't have changed the script. I should have kept it the same and input the variables into the teminal. This is because if I changed the script for this one task, I can't run this changed script for any other task, which defeats the point of a script. I also did not need to seperate the commands so much, but I think I did because of the confusion with the bullet points- I thought each bullet point indicated a different command to input into the terminal. I must have forgotten that Addtionally, I had metadata.tsv saved in GA3 in data/, so I used the path for metadata.tsv under the garrigos-data file, and used the absolute path (even though i could have used a relative path of ../garrigos-data/meta/metadata.tsv) to the file. 

a. Reverting the script to be:
```bash 
file="$1"
line_numb="$2"

cat $file | head -n $line_numb | tail -n 1
```
b. Adding variables to the terminal: 
```bash 
file_name=metadata.tsv
line_number=2
```
c. Inputting the command to run the script: 
```bash
bash scripts/printline.sh data/"$file_name" "$line_number" > results/"$file_name"_"$line_number"
```
What is this command doing? We created two new variables, which we assigned the file name and line number to that we want. When we are inputting the command, instead of doing `bash scripts/printline.sh <file location> <Desired line number> > <desired locaiton>` like for the questions above, we are using the variables instead. However, instead of just doing `bash scripts/printline.sh "$file_name" "$line_number" > "$file_name"_"$line_number"` I had to include the `data/` and `results/` path to indicate where the file could be found and under which directory the output should go. I had trouble fully understanding this at first, but now I understand that the command I put in is just like the commands I was using before (if I was taking from data/). My command without the variables would just translate to `bash scripts/printline.sh data/metadata.tsv 2 > results/metadata.tsv_2. 


The program “Trim-Galore”, which you’ll use in the next few weeks of the course, trims and filters FASTQ files to remove adapters, poor quality bases, and short reads. Here, you’ll find and test-run containers with two different versions of this program.

10. Go to https://seqera.io/containers and find a container image for the program (default, i.e. latest, version). Back in VS Code, test-run the container with the command trim_galore -v.

```bash 
apptainer exec oras://community.wave.seqera.io/library/trim-galore:0.6.10--bc38c9238980c80e trim_galore -v
```
Output: 
```bash 
INFO:    Downloading oras image
465.8MiB / 465.8MiB [==============================================================================================================] 100 % 94.3 MiB/s 0s
INFO:    gocryptfs not found, will not be able to use gocryptfs

                        Quality-/Adapter-/RRBS-/Speciality-Trimming
                                [powered by Cutadapt]
                                  version 0.6.10

                               Last update: 02 02 2023
 ``` 
11. It turns out that your collaborator has been using an older version of Trim-Galore to trim other FASTQ files in the same project, so you decide that it will be best if you use that same version as well. Find a container for Trim-Galore version 0.5.0 and test-run it with the same command as above. Are the versions printed in both cases as expected?

input: 
```bash 
apptainer exec oras://community.wave.seqera.io/library/trim-galore:0.5.0--16bd677ee493f6cd trim_galore -v
```
output: 
```bash 
INFO:    Downloading oras image
409.7MiB / 409.7MiB [==============================================================================================================] 100 % 83.9 MiB/s 0s
INFO:    gocryptfs not found, will not be able to use gocryptfs

                        Quality-/Adapter-/RRBS-/Hard-Trimming
                                (powered by Cutadapt)
                                  version 0.5.0

                               Last update: 28 06 2018 
```
They're both printed as expected with the verisons matching up. 

## Part E: Modules and Pandoc 

12. See if Pandoc is available at OSC prior to loading anything, and if so, which version, by running pandoc -v. Then, search the internet to check if that Pandoc version is the most recent one.

After running `pandoc -v` the output was:
```bash 
pandoc 2.14.0.3
Compiled with pandoc-types 1.22.1, texmath 0.12.3.3, skylighting 0.10.5.2,
citeproc 0.4.0.1, ipynb 0.1.0.1
User data directory: /users/PAS2880/bateman139/.local/share/pandoc
Copyright (C) 2006-2021 John MacFarlane. Web:  https://pandoc.org
This is free software; see the source for copying conditions. There is no
warranty, not even for merchantability or fitness for a particular purpose.
```

By searching the internet, (seqera) I found that there is a more up-to-date version at 3.8.1.

13. Check what other versions of Pandoc are available in OSC Lmod modules, and load the module with the most recent available Pandoc version.

Input: 
```bash 
module spider pandoc -v 
```
output (shortened):
```bash
  pandoc:
     Versions:
        pandoc/2.19.2
        pandoc/3.6.4
```
Input: 
```bash
module load pandoc/3.6.4
```
14. Use the below Pandoc command to create a PDF of your README.md, and check whether the PDF file is there.
It's there.

15. To view PDF files in VS Code, you’ll first need to install a VS Code extension. Install the extension “Papyrus PDF Preview”, and take a look at your PDF. Then, download the PDF file to your computer and also take a look at it there.

Installed and downloaded.

16. Does everything in the rendered PDF look OK? Or did you make formatting errors, or did anything else not render as expected? If so, update your Markdown file, rerender the PDF, and check again.

I believe everything looks correct. 










