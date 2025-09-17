#!/bin/bash
# need to set up to correct db environment first before running this rman backup script
# also need to searh and replace the hard coded backup directory info to suit yur environment
# Lei Sun
echo "Starting at $(date)"
##export NLS_DATE_FORMAT="DD-MON-YYYY HH24:MI"
export NLS_DATE_FORMAT="YYYY-MM-DD HH24:MI:SS"
rman target / << RMANEOF
CONFIGURE DEFAULT DEVICE TYPE TO DISK;
CONFIGURE CONTROLFILE AUTOBACKUP OFF;
CONFIGURE COMPRESSION ALGORITHM 'BASIC';
CONFIGURE DEVICE TYPE DISK PARALLELISM 8 BACKUP TYPE TO COMPRESSED BACKUPSET;
CONFIGURE CHANNEL DEVICE TYPE DISK FORMAT '/u01/backup/RMAN_backup/DB_NAME/20240829/%d_%U.bkp';
CONFIGURE BACKUP OPTIMIZATION OFF;
sql 'alter system archive log current';
sql 'alter system archive log current';
backup as compressed backupset incremental level 0 database plus archivelog;
backup current controlfile format  '/u01/backup/RMAN_backup/DB_NAME/20240829/controlfile_%d_%U.bkp' force;
backup spfile format '/u01/backup/RMAN_backup/DB_NAME/20240829/spfile_%d_%U' force;
CONFIGURE CHANNEL DEVICE TYPE DISK CLEAR;
RMANEOF
echo "Finished at $(date)"

