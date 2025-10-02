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