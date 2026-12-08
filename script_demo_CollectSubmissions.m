%% Introduction to and Purpose of the Code
% This is the explanation of the code that can be found by running
%
%       script_demo_CollectSubmissions.m
%
% This is a script to demonstrate the functions within the CollectSubmissions code
% library. This code repo is typically located at:
%
%   https://github.com/ivsg-psu/Classes_Grading_CollectSubmissions
%
% If you have questions or comments, please contact Sean Brennan at
% sbrennan@psu.edu
%
% IVSG template: main demo v1.2 (2026-11-29)
%
% This code repo contains tools that do the following steps:
%
% * Downloads student folders from OneDrive
%
% * Compares these submissions to a local copy, identifying any differences
%
% * For files/directories that are different, creates a backup copy of the
% old version
%
% * Keeps a tally of which submissions are complete
% 
% * Send emails to students automatically that their submissions were
% received
% 
% As well, step-by-step instructions for using this code are provided in
% the README.md file.

% REVISION HISTORY:
% 
% 2026_01_09 by Sean Brennan, sbrennan@psu.edu
% - Created the first version for use in the Vehicle Dynamics course
%
% 2026_01_16 by Sean Brennan, sbrennan@psu.edu
% - Wrote fcn_CollectSubmissions_confirmSubmissions
%   % * Used archiveChanges as starter
%   % * This is a function that emails students to confirm submissions
%   % * Lets users know that the file(s) were received 
%   % * How it works:
%   %   % * Loops through change list between cloud and local mirror, 
%   %   % * Finds if any match an assignment string, 
%   %   % * Checks if the user preferences indicate that confirmations are
%   %   %   % desired.
%   %   % * Sends confirmation emails to the associated emails 
% - Wrote fcn_CollectSubmissions_setRcloneFolder
%   % * Sets the path to the local install of the rclone software based on 
%   %   % the current computer
%
% (new release)
%
% 2026_01_23 by Sean Brennan, sbrennan@psu.edu
% - In main script
%   % * Simplified the call sequence to match, exactly, the usage expected
%   %   % in practice
% - Wrote fcn_CollectSubmissions_confirmGrades
%   % * Used confirmSubmissions as starter
%   % * This is a function that emails students to let them know grades
%   % * How it works:
%   %   % * Loops through change list between cloud and local mirror, 
%   %   % * Finds if any match an assignment string, 
%   %   % * Checks if the user preferences indicate that grades are
%   %   %   % desired.
%   %   % * Sends summary emails to the associated emails 
% - In fcn_CollectSubmissions_confirmSubmissions
%   % * Updated to use correct preferences field
%   % * Updated to send verifications on modification AND addition
%   % * Fixed bug where PSU email used, not preferred email. Now using
%   %   % preferred email.
% - In fcn_CollectSubmissions_updateLog
%   % * Added plotting of results
%   % * Added automatic header if new log is being made
% - Wrote fcn_CollectSubmissions_gradeAssignment
%   % * Used fcn_CollectSubmissions_confirmSubmissions as starter
%   % * Grades assignments and enters results into the student roster
%
% (new release)
%
% 2026_01_24 by Sean Brennan, sbrennan@psu.edu
% - In fcn_CollectSubmissions_updateLog
%   % * Changed plot style to see locations of data collection
%
% (new release)
%
% 2026_01_24 by Sean Brennan, sbrennan@psu.edu
% - In fcn_CollectSubmissions_setRcloneFolder
%   % * Updated folder for E5-ME-SEBR02
%
% (new release)
%
% 2026_01_25 by Sean Brennan, sbrennan@psu.edu
% - In fcn_CollectSubmissions_updateLog
%   % * Removed unused function
%   % * Removed debug supression comment that is now unneeded
% - In fcn_CollectSubmissions_confirmGrades
%   % * Added a debug mode where students are NEVER emailed unless -1 is
%   %   % passed as the figure number.
%   % * Emails snb10+debug@psu.edu as debug email
% - In fcn_CollectSubmissions_confirmSubmissions
%   % * Added a debug mode where students are NEVER emailed unless -1 is
%   %   % passed as the figure number.
%   % * Emails snb10+debug@psu.edu as debug email
% - In fcn_CollectSubmissions_downloadFolders
%   % * Added more detail to input arguments, for clarity
%
% (new release)
%
% 2026_01_25 by Sean Brennan, sbrennan@psu.edu
% - In fcn_CollectSubmissions_loopOverCollections
%   % * Addes safeMode for student emails
%
% (new release)
%
% 2026_01_25 by Sean Brennan, sbrennan@psu.edu
% - In fcn_CollectSubmissions_confirmGrades
%   % * Fixed bug where -1 was used to cause safeMode, causing errors with
%   %   % fastMode. Fixed to use -10 instead.
% - In fcn_CollectSubmissions_confirmSubmissions
%   % * Fixed bug where -1 was used to cause safeMode, causing errors with
%   %   % fastMode. Fixed to use -10 instead.
% - In fcn_CollectSubmissions_loopOverCollections
%   % * Fixed bug where -1 was used to cause safeMode, causing errors with
%   %   % fastMode. Fixed to use -10 instead.
%
% (new release)
%
% 2026_01_27 by Sean Brennan, sbrennan@psu.edu
% - In fcn_CollectSubmissions_gatherSubmissionsIntoTable
%   % * Fixed one situation where student entering bad number crashes the code
%
% (new release)
%
% 2026_02_01 by Sean Brennan, sbrennan@psu.edu
% - In fcn_CollectSubmissions_downloadFolders
%   % * If locked files are detected, deletes all of them
% - In fcn_CollectSubmissions_loopOverCollections
%   % * Clears out locking file in rclone
%   % * Adds assignment string to search criteria for archive counting
% - In fcn_CollectSubmissions_updateLog
%   % * Improved fprint outputs
% - In the main demo code
%   % * Removed script_test_all_functions and using DebugTools function
%   %   % instead
%
% (new release)
%
% 2026_02_02 by Sean Brennan, sbrennan@psu.edu
% - In fcn_CollectSubmissions_setRcloneFolder
%   % * Updated folder for E5-ME-L-SEBR12
%
% (new release)
%
% 2026_02_02 by Sean Brennan, sbrennan@psu.edu
% - In fcn_CollectSubmissions_downloadFolders
%   % * Added error catching on rclone command to show critical errors
%
% (new release)
%
% 2026_02_02 by Sean Brennan, sbrennan@psu.edu
% - In fcn_CollectSubmissions_updateLog2
%   % * Wrote the code originally, using fcn_CollectSubmissions_updateLog
%   %   % as starter
%   % * Added roster input to allow plotting (later) of percentage correct
%   % * Updated plot output to auto-scale with number of students
%
% (new release)
%
% 2026_12_04 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_demo_CollectSubmissions
%   % * Moved to IVSG template v1.2: settings this repo changes are in
%   %   % the "EDIT HERE" sections near the top; the install code is the
%   %   % verbatim "IVSG BOOTSTRAP" block at the end of this file
%   % * Only Functions goes on the path. Data is left off, so that
%   %   % student files under Data/CloudMirror and Data/Archive can never
%   %   % run in place of a library function
%   % * Not a class repo (FlagClassRepo false): this is a faculty tool
%   % * The demo stops (return) before the collection code, which reads
%   %   % OneDrive; that code now calls
%   %   % fcn_CollectSubmissions_loopOverCollections instead of repeating
%   %   % its loop, and loads the roster from Rosters/ or the CSV
%   % * Removed the PlotRoad settings (PlotRoad is not used here)
%   % * assignmentString is the assignment name only ('Week01_HW01'), as
%   %   % loopOverCollections expects; Rosters is created if missing
% - Installer/fcn_DebugTools_autoInstallRepos.m: updated to the copy in
%   % DebugTools 2026_12_03 (needed by the v1.2 bootstrap)

% TO-DO:
% - 2026_01_09 by Sean Brennan, sbrennan@psu.edu
%   * (add items here)


%% Make sure we are running out of root directory
st = dbstack; 
thisFile = which(st(1).file);
[filepath,~,~] = fileparts(thisFile);
cd(filepath);

%% Settings for this repo (EDIT HERE)
% Everything a repo changes is in this section. The bootstrap block at the
% end of this file reads these settings; it must not be edited.

% Short name of this repo, as used in function names
% (fcn_CollectSubmissions_...) and in its environment flags
% (MATLABFLAG_COLLECTSUBMISSIONS_...)
repoSettings.RepoShortName = 'CollectSubmissions';

% The MATLAB release this code is tested on. Users on another release are
% warned at install.
repoSettings.ExpectedRelease = '2025b';

% Folders of this repo to add to the MATLAB path, with all their
% subfolders. Old code must not be inside these folders (keep it in
% Archive, which is not on the path). Data is left off on purpose: it holds
% student folders (Data/CloudMirror, Data/Archive), and a student file
% named like a library function must never run in its place. Files in Data
% are loaded by their full path instead.
repoSettings.ProjectFolders = {'Functions'};

% Class repos only: set to true to create the Submissions and StudentWork
% folders. This repo is a faculty tool, not a class repo.
repoSettings.FlagClassRepo = false;

% Dependencies: the GitHub repos this repo needs. DebugTools is always
% installed first, even if not listed. Each dependency takes five lines.
% This repo must never list itself.
repoSettings.DependencyURLs = {};
repoSettings.DependencySubfolders = {};
repoSettings.DependencyInstallRootNames = {};
repoSettings.DependencySubdependencyRootNames = {};

ithRepo = length(repoSettings.DependencyURLs) + 1;
repoSettings.DependencyURLs{ithRepo} = 'https://github.com/ivsg-psu/Classes_Grading_LoadRoster';
repoSettings.DependencySubfolders{ithRepo} = {'Functions','Data'};
repoSettings.DependencyInstallRootNames{ithRepo} = 'LoadRoster';
repoSettings.DependencySubdependencyRootNames{ithRepo} = {};


%% Settings for installed libraries (EDIT HERE)
% None. The libraries' own defaults are used.


%% START OF STANDARD INSTALLER CODE %%%%%%%%%
% Only the two flag names below carry the repo's short name.

%%% Clear paths and folders, if needed
if 1==1
	clear flag_CollectSubmissions_Folders_Initialized
end

if 1==0
	fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
end

if 1==0
	% Resets all paths to factory default
	restoredefaultpath;
end


% Do we need to set up the work space?
if ~exist('flag_CollectSubmissions_Folders_Initialized','var') || 0==flag_CollectSubmissions_Folders_Initialized
	fcn_INTERNAL_setupWorkspace(repoSettings);
	flag_CollectSubmissions_Folders_Initialized = 1;
else
	fprintf(1,'Skipping installs as it appears this was completed previously in this session.\n');
end

%%%% END OF STANDARD INSTALLER CODE %%%%%%%%%


%% Check if repo is ready for release
% Slow: runs every test script in the repo. Use before a release only.
if 1==0
	figNum = 999999;
	repoShortName = ['_' repoSettings.RepoShortName '_'];
	fcn_DebugTools_testRepoForRelease(repoShortName, (figNum));
end

%% Start of Demo Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____ _             _            __   _____                          _____          _
%  / ____| |           | |          / _| |  __ \                        / ____|        | |
% | (___ | |_ __ _ _ __| |_    ___ | |_  | |  | | ___ _ __ ___   ___   | |     ___   __| | ___
%  \___ \| __/ _` | '__| __|  / _ \|  _| | |  | |/ _ \ '_ ` _ \ / _ \  | |    / _ \ / _` |/ _ \
%  ____) | || (_| | |  | |_  | (_) | |   | |__| |  __/ | | | | | (_) | | |___| (_) | (_| |  __/
% |_____/ \__\__,_|_|   \__|  \___/|_|   |_____/ \___|_| |_| |_|\___/   \_____\___/ \__,_|\___|
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Start%20of%20Demo%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

disp('Welcome to the demo code for the CollectSubmissions library!')

%% FORCE ERROR SO FOLLOWING CODE WILL ONLY RUN WITH USER FORCING
% The code below reads the class OneDrive through rclone and works on
% student files. Run it section by section, on purpose, never by running
% the whole demo.
return
warning('Intentionally pausing here to stop code from running further.'); %#ok<UNRCH>
pause;

%% Load or create roster
% Uses the most recent roster saved by fcn_CollectSubmissions_loopOverCollections
% in Rosters/, or, if there is none yet, reads the Canvas roster CSV.
rostersFolder = fullfile(pwd,'Rosters');
dataFiles = dir(fullfile(rostersFolder,'roster*.mat'));

if isempty(dataFiles)
	fprintf(1,'Loading the class roster using Canvas.\n');
	CSVPath = fullfile(pwd,'Data','roster_2026_09_04b.csv');
	emailForAddedTestStudents = 'snb10@psu.edu';
	rosterTable = fcn_LoadRoster_rosterTableFromCSV(CSVPath, (emailForAddedTestStudents), (1));
else
	mostRecent = dataFiles(end).name;
	fprintf(1,'Loading the most recent class roster: %s.\n', mostRecent);
	load(fullfile(rostersFolder,mostRecent),'rosterTable');
end

%% Define core paths
pathToMirrorFolder = fullfile(pwd,'Data','CloudMirror');
pathToArchiveFolder = fullfile(pwd,'Data','Archive');

%% Create test folders? Done once only at start of semester
if 1==0

	%%%%%%%%%%%%%%%%%%%%%%%%%%
	% Create the mirror folder
	fprintf(1,'Preparing the CloudMirror folders.\n');

	% Only change this to 1==1 if sure that starting a new install (like at
	% start of semester!): it deletes the whole mirror folder
	if 1==0
		if exist(pathToMirrorFolder,'dir')
			% Remove the directory
			rmdir(pathToMirrorFolder, 's');
		end
		assert(~exist(pathToMirrorFolder,'dir'));
	end

	if ~exist(pathToMirrorFolder,'dir')
		% Create the student directories
		fprintf(1,'Creating student template folders in the data folder.\n');
		fcn_LoadRoster_createSubmissionFolders(pathToMirrorFolder, rosterTable, (1))
	end
	assert(exist(pathToMirrorFolder,'dir'));


	%%%%%%%%%%%%%%%%%%%%%%%%%%
	% Create the archive folder
	fprintf(1,'Preparing the Archive folders.\n');

	% Only change this to 1==1 if sure that starting a new install: it
	% deletes the whole archive folder
	if 1==0
		if exist(pathToArchiveFolder,'dir')
			% Remove the directory
			rmdir(pathToArchiveFolder, 's');
		end
		assert(~exist(pathToArchiveFolder,'dir'));
	end

	if ~exist(pathToArchiveFolder,'dir')
		% Create the student directories
		fprintf(1,'Creating archive folders in the data folder.\n');
		fcn_LoadRoster_createSubmissionFolders(pathToArchiveFolder, rosterTable, (1))
	end
	assert(exist(pathToArchiveFolder,'dir'));

end % Ends done-once items

%% Set variables
% Make sure to run rclone config and use the OneDrivePSU as the name to
% point to the PSU OneDrive account
%
% Command to check folder:
% rclone lsd --max-depth 1 "OneDrivePSU:/Classes/ME452 Vehicle Dynamics/00_Submissions"
%
% figNum: a positive number plots results and keeps safe mode on, so that
% no student is emailed (emails go to the debug address only). A number
% below -1 (for example -10001) turns safe mode off and emails students.

cloudFolder = 'OneDrivePSU:/Classes/ME452 Vehicle Dynamics/00_Submissions';
localFolder = pathToMirrorFolder;
archiveFolder = pathToArchiveFolder;
% The assignment name only, for example 'Week10_EXAM2'. The loop adds the
% 'SUBMISSION_' prefix and '_' suffix itself when it looks for files.
assignmentString = 'Week01_HW01';
gradingFunction = @fcn_INTERNAL_gradeAssignment;
logFile = fullfile(pwd,'Data','logFile.csv');
exitCounter = []; % Empty: loop until stopped (Ctrl+C)
figNum = 10001;

%% Loop through time, gathering, grading, and emailing submissions
% The loop saves a copy of the roster in Rosters after every turn, and
% stops with an error if that folder is missing
if ~exist(rostersFolder,'dir')
	mkdir(rostersFolder);
end
updatedRosterTable = fcn_CollectSubmissions_loopOverCollections(...
	rosterTable, ...
	cloudFolder, localFolder, archiveFolder, ...
	assignmentString, gradingFunction, logFile, (exitCounter), (figNum));

%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%§

%% fcn_INTERNAL_gradeAssignment
function [percent, comments] = fcn_INTERNAL_gradeAssignment(answers)
numAnswers = length(answers);
percent = 0;
for ith_answer = 1:numAnswers
	percent = percent + 1/numAnswers;
	comments{ith_answer} = sprintf('Prob %.0f: correct',ith_answer);
end
end % ends fcn_INTERNAL_gradeAssignment

%% IVSG BOOTSTRAP v1.2 (2026-11-29) BEGIN %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Copy this block verbatim from Errata_MATLAB_Templates. Do not edit it:
% everything a repo changes is in "Settings for this repo (EDIT HERE)" at
% the top of this file. A newer version of this block is copied over the
% whole block, from BEGIN to END.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% function fcn_INTERNAL_clearUtilitiesFromPathAndFolders
function fcn_INTERNAL_clearUtilitiesFromPathAndFolders
% Clear out the variables
clear global flag* FLAG*
clear flag*
clear path

% Clear out any path directories under Utilities
path_dirs = regexp(path,'[;]','split');
utilities_dir = fullfile(pwd,filesep,'Utilities');
for ith_dir = 1:length(path_dirs)
    utility_flag = strfind(path_dirs{ith_dir},utilities_dir);
    if ~isempty(utility_flag)
        rmpath(path_dirs{ith_dir});
    end
end

% Delete the Utilities folder, to be extra clean!
if  exist(utilities_dir,'dir')
    [status,message,message_ID] = rmdir(utilities_dir,'s');
    if 0==status
        error('Unable remove directory: %s \nReason message: %s \nand message_ID: %s\n',utilities_dir, message,message_ID);
    end
end

end % Ends fcn_INTERNAL_clearUtilitiesFromPathAndFolders

%% function fcn_INTERNAL_checkForPriorDebugInstall
function [flag_previousInstallFound, func_handle_addSubdirectoriesToPath, func_handle_autoInstallRepos, func_handle_isThisComputerOnline] = fcn_INTERNAL_checkForPriorDebugInstall

% Initialize default outputs
flag_previousInstallFound = false;
func_handle_addSubdirectoriesToPath = [];
func_handle_autoInstallRepos  = [];
func_handle_isThisComputerOnline  = [];

% Navigate to the Utilities directory
utilitiesFolderSearch = fullfile(pwd,'Utilities');
if exist(utilitiesFolderSearch,'dir')
	dirCommand = fullfile(utilitiesFolderSearch,'DebugTools*.');
	debugsInstalled = dir(dirCommand);

	% Were any DebugTools installs found?
	if ~isempty(debugsInstalled)
		flag_previousInstallFound = true; % Mark flag that it was found
		mostRecentDebugInstall = fullfile(debugsInstalled(end).folder,debugsInstalled(end).name,'Functions');

		currentFolder = pwd; % Save the current folder

		cd(mostRecentDebugInstall); % Move into the utilities folder

		% Create a function handles
		func_handle_addSubdirectoriesToPath = @fcn_DebugTools_addSubdirectoriesToPath;
		func_handle_autoInstallRepos = @fcn_DebugTools_autoInstallRepos;
		func_handle_isThisComputerOnline = @fcn_DebugTools_isThisComputerOnline;

		% Return to the root directory
		cd(currentFolder);
	end
end
end % Ends fcn_INTERNAL_checkForPriorDebugInstall


%% function fcn_INTERNAL_checkForAutoinstall
function [flag_previousInstallFound, func_handle_autoInstallRepos] = fcn_INTERNAL_checkForAutoinstall

flag_previousInstallFound = false;

% Navigate to the Utilities directory
autoinstallFolderSearch = fullfile(pwd,'Installer');
if exist(autoinstallFolderSearch,'dir')
	flag_previousInstallFound = true;% Set flag to indicate it was found
	currentFolder = pwd; % Save the current folder
	cd(autoinstallFolderSearch); % Move into the Installer folder
	func_handle_autoInstallRepos = @fcn_DebugTools_autoInstallRepos; % Create function handle
	cd(currentFolder); % Return to the root directory
end
end % fcn_INTERNAL_checkForAutoinstall

%% fcn_INTERNAL_setupWorkspace
function fcn_INTERNAL_setupWorkspace(repoSettings)

%% Install dependencies
% The repos to install are listed in repoSettings (see "Settings for this
% repo (EDIT HERE)" at the top of the demo script). Note that DebugTools
% is always installed automatically, first, even if not listed.
dependencyURLs = repoSettings.DependencyURLs;
dependencySubfolders = repoSettings.DependencySubfolders;
dependencyInstallRootName = repoSettings.DependencyInstallRootNames;
dependencySubdependencyRootNames = repoSettings.DependencySubdependencyRootNames;

% Collect all the dependencies together in one list, and print them
directDependencies = {};
indirectDependencies = {};
for jth_repo = 1:length(dependencyURLs)
	directDependencies = unique([directDependencies; dependencyInstallRootName{jth_repo}], 'stable');
	indirectDependencies = unique([indirectDependencies; dependencySubdependencyRootNames{jth_repo}(:)], 'stable');
end
indirectDependencies = unique([indirectDependencies; directDependencies]);

fprintf(1,'This %s repo has the following direct dependencies:\n',repoSettings.RepoShortName);
if isempty(directDependencies)
	fprintf(1,'\t(none besides DebugTools)\n');
else
	fprintf(1,'\t%s\n', directDependencies{:});
end
fprintf(1,'This %s repo has the following indirect dependencies:\n',repoSettings.RepoShortName);
if isempty(indirectDependencies)
	fprintf(1,'\t(none besides DebugTools)\n');
else
	fprintf(1,'\t%s\n', indirectDependencies{:});
end

% Check if prior installs exist
[flag_previousDebugFound, func_handle_addSubdirectoriesToPath, func_handle_autoInstallReposDebug, func_handle_isThisComputerOnline] = fcn_INTERNAL_checkForPriorDebugInstall;
[flag_previousAutoinstallFound, func_handle_autoInstallReposAutoinstall] = fcn_INTERNAL_checkForAutoinstall;

if ~flag_previousDebugFound && ~flag_previousAutoinstallFound
	error('Installers are missing. Irrecoverable error!');
else
	% Decide which autoInstaller to use, defaulting to the most recent
	% one
	if flag_previousDebugFound
		func_handle_autoInstallRepos = func_handle_autoInstallReposDebug;
	else
		func_handle_autoInstallRepos = func_handle_autoInstallReposAutoinstall;
	end
end

% Check if online?
if flag_previousDebugFound
	flag_isOnline = func_handle_isThisComputerOnline();
else
	flag_isOnline = true; % Default to assuming online
end

% If computer is offline, install folders manually
if ~flag_isOnline
	fprintf(1,'This computer appears to be offline. The code will be run with libraries that are already installed. However, any updates to these libraries including bug fixes may be missed. Use code with caution.\n');
	fprintf(1,'Press any key to continue.\n');
	% pause;

	if ~flag_previousDebugFound
		error('Computer appears offline and no prior installs found of debug folders. A prior install of this folder is needed to proceed. Quitting.');
	end
	pathToSearch = fullfile(pwd,'Utilities');
	subfolders = dir(pathToSearch);
	subfolders = subfolders([subfolders.isdir]);
	namedSubfolders = subfolders(~ismember({subfolders.name},{'.','..'}));
	existingFolderNameList = {namedSubfolders.name}';

	dependencyInstallRootName = [{'DebugTools'},dependencyInstallRootName(:)']';
	dependencySubfolders      = [{{'Functions','Data'}},dependencySubfolders(:)']';
	% Add each locally available dependency to the MATLAB path
	for ith_repo = 1:length(dependencyInstallRootName)
		thisRootName = dependencyInstallRootName{ith_repo};

		if ~any(contains(existingFolderNameList,thisRootName))
			error('A required dependency, named %s, was not found among the packages already installed in the Utilities folder. A prior install of this folder is needed to proceed. Quitting.',thisRootName);
		else
			folderIndexToAdd = find(contains(existingFolderNameList,thisRootName),1);
		end

		fprintf(1,'\tAdding already installed library to the path: %s\n',namedSubfolders(folderIndexToAdd).name);
		thisFolderRoot = fullfile(namedSubfolders(folderIndexToAdd).folder,namedSubfolders(folderIndexToAdd).name);
		func_handle_addSubdirectoriesToPath(thisFolderRoot,dependencySubfolders{ith_repo});
	end

else
	% Clear prior global variable flags
	clear global FLAG_*

	% Call the function to do the install
	func_handle_autoInstallRepos(dependencyURLs, dependencySubfolders, (0), (-1));
end

%% Class repos only: create the Submissions and StudentWork folders
% Done before the path is set, so that Submissions exists when it is added
if repoSettings.FlagClassRepo
	if ~exist(fullfile(pwd,'Submissions'),'dir')
		mkdir('Submissions');
	end
	if ~exist(fullfile(pwd,'StudentWork'),'dir')
		mkdir('StudentWork');
	end
end

% Add this repo's folders to the path. ProjectFolders is the only list of
% folders put on the path, including class folders such as Assignments
this_project_folders = repoSettings.ProjectFolders;
fprintf(1,'\tAdding this project folders to the path: \n');
for ith_folder = 1:length(this_project_folders)
	thisFolder = this_project_folders{ith_folder};
	fprintf(1,'\t\tAdding subfolder: %s\n',thisFolder);
end
fcn_DebugTools_addSubdirectoriesToPath(pwd,this_project_folders)


%% Set environment flags for input checking in this library
% These are values to set if we want to check inputs or do debugging
upperName = upper(repoSettings.RepoShortName);
setenv(sprintf('MATLABFLAG_%s_FLAG_CHECK_INPUTS',upperName),'1');
setenv(sprintf('MATLABFLAG_%s_FLAG_DO_DEBUG',upperName),'0');


%% Set up warnings
thisVersion = version('-release');
thisVersionYear = str2double(thisVersion(1:4));
expectedRelease = repoSettings.ExpectedRelease;
expectedYear = str2double(expectedRelease(1:4));

% Confirm that this is the expected release
if ~strcmpi(thisVersion,expectedRelease)

	% Save current backtrace state, turn it off, issue the warning, then restore
	saved = warning("query","backtrace");
	warning("off","backtrace");
	if thisVersionYear<expectedYear
		warning('Expected MATLAB release %s, but found older release %s instead.',expectedRelease,thisVersion);
		fcn_DebugTools_cprintf('*red','Many errors may be introduced by using an older MATLAB version.\n Users of out-of-date versions are far more likely to face additional challenges in running this code.\n');
	else
		warning('Expected MATLAB release %s, but found release %s instead.',expectedRelease,thisVersion);
		fcn_DebugTools_cprintf('*red','Other versions have not been tested yet but should work.\nPlease report any code discrepancies so that the code can remain up-to-date!\n');
	end
	warning(saved);
	fprintf(1,'Press any key to continue.\n');
	pause;
end

thisPath = pwd;

% Confirm that path contains no spaces
if contains(thisPath,' ')
	warning('A space character was found in the working path: %s. Spaces in file names and paths can cause evaluation errors in some of the functions within this code set.',thisPath);
	fcn_DebugTools_cprintf('*red','Please consider installing the code into a folder that has no spaces.');
	fprintf(1,'Press any key to continue.\n');
	pause;
end

% Confirm that path contains no minus signs
if contains(thisPath,'-')
	warning('A minus character was found in the working path: %s. Minus signs in file names and paths will cause evaluation errors in some of the functions within this code set.',thisPath);
	fcn_DebugTools_cprintf('*red','Please re-install the code into a folder that has no minus signs in the path name.');
	fprintf(1,'Press any key to continue.\n');
	pause;
end


end % Ends fcn_INTERNAL_setupWorkspace

%% IVSG BOOTSTRAP v1.2 (2026-11-29) END %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

