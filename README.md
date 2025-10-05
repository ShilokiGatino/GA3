## Part A 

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

## Part B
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
   Which would've been the proper use of the code, and it was ran successfully. 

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
bash scripts/concat.sh data/ERR10802863_R1.fastq.gz data/ERR10802863_R2.fastq.gz "concat_fastq_files"
```
Output: 
```bash 
-rw-rw----+ 1 bateman139 PAS2880 42M Oct  4 21:56 Concat_fastq_files
-rw-rw----+ 1 bateman139 PAS2880 21M Oct  2 11:15 data/ERR10802863_R1.fastq.gz
-rw-rw----+ 1 bateman139 PAS2880 22M Oct  2 11:15 data/ERR10802863_R2.fastq.gz
```
The file "Concat_fastq_file" was created and the contents of both fastq files was transfered into it. 
