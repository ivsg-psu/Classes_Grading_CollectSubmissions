% script_test_fcn_CollectSubmissions_loopOverCollections.m
% tests fcn_CollectSubmissions_loopOverCollections.m

% REVISION HISTORY:
%
% 2026_01_25 by Sean Brennan, sbrennan@psu.edu
% - Wrote fcn_CollectSubmissions_loopOverCollections
%   % * Used fcn_CollectSubmissions_confirmSubmissions as starter
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_CollectSubmissions_loopOverCollections
%   % * Added BUG case 90001: calls without a usable figNum (B001, W004)

% TO-DO:
%
% 2026_01_16 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Set up the workspace
close all

%% Code demos start here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____                              ____   __    _____          _
%  |  __ \                            / __ \ / _|  / ____|        | |
%  | |  | | ___ _ __ ___   ___  ___  | |  | | |_  | |     ___   __| | ___
%  | |  | |/ _ \ '_ ` _ \ / _ \/ __| | |  | |  _| | |    / _ \ / _` |/ _ \
%  | |__| |  __/ | | | | | (_) \__ \ | |__| | |   | |___| (_) | (_| |  __/
%  |_____/ \___|_| |_| |_|\___/|___/  \____/|_|    \_____\___/ \__,_|\___|
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Demos%20Of%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 1

close all;
fprintf(1,'Figure: 1XXXXXX: DEMO cases\n');

%% DEMO case: basic example with defaults
figNum = 10001;
titleString = sprintf('DEMO case: basic example with defaults');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;


%%%%% 
% Load or create roster
rostersFolder = fullfile(pwd,'Rosters');
dataFiles = dir(fullfile(rostersFolder,'roster*.mat'));

if isempty(dataFiles)
	fprintf(1,'Loading the class roster using Canvas.\n');
	CSVPath = fullfile(cd,'Data','roster_2026_01_19.csv');
	emailForAddedTestStudents = 'snb10@psu.edu';
	rosterTable = fcn_LoadRoster_rosterTableFromCSV(CSVPath, (emailForAddedTestStudents), (1));
else
	mostRecent = dataFiles(end).name;
	fprintf(1,'Loading the most recent class roster: %s.\n', mostRecent);
	load(fullfile(rostersFolder,mostRecent),'rosterTable');
end

%%%%%%
%  Set variables and core paths
pathToMirrorFolder = fullfile(pwd,'CloudMirror');
pathToArchiveFolder = fullfile(pwd,'Archive');

% Make sure to run rclone config and use the OneDrivePSU as the name to
% point to the PSU OneDrive account
%
% Command to check folder:
% rclone lsd --max-depth 1 "OneDrivePSU:/Classes/ME452 Vehicle Dynamics/00_Submissions"

cloudFolder = 'OneDrivePSU:/Classes/ME452 Vehicle Dynamics/00_Submissions';
localFolder = pathToMirrorFolder;
archiveFolder = pathToArchiveFolder;
gradingFunction = @fcn_INTERNAL_gradeAssignment;
assignmentString = 'Week01_HW01';
logFile     = fullfile(pwd,'Data','logFile.csv');
exitCounter = 2;

%%%%%%%%%%
% Call the function
updatedRosterTable = fcn_CollectSubmissions_loopOverCollections(...
	rosterTable, ...
	cloudFolder, localFolder, archiveFolder, ...
	assignmentString, gradingFunction, logFile, (exitCounter), (figNum));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(istable(updatedRosterTable));

% Check variable sizes
assert(height(updatedRosterTable) == height(rosterTable));

% % Check variable values
% % Are the laps starting at expected points?
% assert(isequal(2,min(cell_array_of_lap_indices{1})));
% assert(isequal(102,min(cell_array_of_lap_indices{2})));
% assert(isequal(215,min(cell_array_of_lap_indices{3})));

% % Make sure plot opened up
% assert(isequal(get(gcf,'Number'),figNum));



%% Test cases start here. These are very simple, usually trivial
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  _______ ______  _____ _______ _____
% |__   __|  ____|/ ____|__   __/ ____|
%    | |  | |__  | (___    | | | (___
%    | |  |  __|  \___ \   | |  \___ \
%    | |  | |____ ____) |  | |  ____) |
%    |_|  |______|_____/   |_| |_____/
%
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=TESTS
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 2

close all;
fprintf(1,'Figure: 2XXXXXX: TEST mode cases\n');

% %% TEST case: This one returns nothing since there is no portion of the path in criteria
% figNum = 20001;
% titleString = sprintf('TEST case: This one returns nothing since there is no portion of the path in criteria');
% fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% figure(figNum); clf;
% 


%% Fast Mode Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ______        _     __  __           _        _______        _
% |  ____|      | |   |  \/  |         | |      |__   __|      | |
% | |__ __ _ ___| |_  | \  / | ___   __| | ___     | | ___  ___| |_ ___
% |  __/ _` / __| __| | |\/| |/ _ \ / _` |/ _ \    | |/ _ \/ __| __/ __|
% | | | (_| \__ \ |_  | |  | | (_) | (_| |  __/    | |  __/\__ \ |_\__ \
% |_|  \__,_|___/\__| |_|  |_|\___/ \__,_|\___|    |_|\___||___/\__|___/
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Fast%20Mode%20Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 8

close all;
fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

% %% Basic example - NO FIGURE
% figNum = 80001;
% fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
% figure(figNum); close(figNum);
% 
% % Make sure to run rclone config and use the OneDrivePSU as the name to
% % point to the PSU OneDrive account
% %
% % Command to check folder:
% % rclone lsd --max-depth 1 "OneDrivePSU:/Classes/ME452 Vehicle Dynamics/00_Submissions"
% 
% rcloneFolder = fcn_CollectSubmissions_setRcloneFolder;
% cloudFolder = 'OneDrivePSU:/Classes/ME452 Vehicle Dynamics/00_Submissions';
% localFolder = fullfile(pwd,'Data','StudentSubmissions');
% archiveFolder = fullfile(pwd,'Data','Archive');
% syncTime = datetime('now');
% 
% [fileContent, ~, ~, timeString, ~] = ...
%     fcn_CollectSubmissions_downloadFolders(rcloneFolder, cloudFolder, localFolder, syncTime, (-1));
% 
% subFolder = [];
% flagArchiveEqualFiles = [];
% 
% 
% %%%%%%%%%%
% % Call the function
% totalsCollected = ...
%     fcn_CollectSubmissions_loopOverCollections(...
%     fileContent, localFolder, archiveFolder, timeString, ...
%     (subFolder), (flagArchiveEqualFiles), ([]));
% 
% % sgtitle(titleString, 'Interpreter','none');
% 
% % Check variable types
% assert(isnumeric(totalsCollected.totalSame));
% assert(isnumeric(totalsCollected.totalAdded));
% assert(isnumeric(totalsCollected.totalDeleted));
% assert(isnumeric(totalsCollected.totalModified));
% assert(isnumeric(totalsCollected.totalErrored));
% 
% % Check variable sizes
% assert(isequal(size(totalsCollected.totalSame),[1 1]));
% assert(isequal(size(totalsCollected.totalAdded),[1 1]));
% assert(isequal(size(totalsCollected.totalDeleted),[1 1]));
% assert(isequal(size(totalsCollected.totalModified),[1 1]));
% assert(isequal(size(totalsCollected.totalErrored),[1 1]));
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
% 
% 
% %% Basic fast mode - NO FIGURE, FAST MODE
% figNum = 80002;
% fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
% figure(figNum); close(figNum);
% 
% % Make sure to run rclone config and use the OneDrivePSU as the name to
% % point to the PSU OneDrive account
% %
% % Command to check folder:
% % rclone lsd --max-depth 1 "OneDrivePSU:/Classes/ME452 Vehicle Dynamics/00_Submissions"
% 
% rcloneFolder = fcn_CollectSubmissions_setRcloneFolder;
% cloudFolder = 'OneDrivePSU:/Classes/ME452 Vehicle Dynamics/00_Submissions';
% localFolder = fullfile(pwd,'Data','StudentSubmissions');
% archiveFolder = fullfile(pwd,'Data','Archive');
% syncTime = datetime('now');
% 
% [fileContent, ~, ~, timeString, ~] = ...
%     fcn_CollectSubmissions_downloadFolders(rcloneFolder, cloudFolder, localFolder, syncTime, (-1));
% 
% subFolder = [];
% flagArchiveEqualFiles = [];
% 
% 
% %%%%%%%%%%
% % Call the function
% totalsCollected = ...
%     fcn_CollectSubmissions_loopOverCollections(...
%     fileContent, localFolder, archiveFolder, timeString, ...
%     (subFolder), (flagArchiveEqualFiles), (-1));
% 
% % sgtitle(titleString, 'Interpreter','none');
% 
% % Check variable types
% assert(isnumeric(totalsCollected.totalSame));
% assert(isnumeric(totalsCollected.totalAdded));
% assert(isnumeric(totalsCollected.totalDeleted));
% assert(isnumeric(totalsCollected.totalModified));
% assert(isnumeric(totalsCollected.totalErrored));
% 
% % Check variable sizes
% assert(isequal(size(totalsCollected.totalSame),[1 1]));
% assert(isequal(size(totalsCollected.totalAdded),[1 1]));
% assert(isequal(size(totalsCollected.totalDeleted),[1 1]));
% assert(isequal(size(totalsCollected.totalModified),[1 1]));
% assert(isequal(size(totalsCollected.totalErrored),[1 1]));
% 
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
% 
% 
% %% Compare speeds of pre-calculation versus post-calculation versus a fast variant
% figNum = 80003;
% fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
% figure(figNum);
% close(figNum);
% 
% 
% % Make sure to run rclone config and use the OneDrivePSU as the name to
% % point to the PSU OneDrive account
% %
% % Command to check folder:
% % rclone lsd --max-depth 1 "OneDrivePSU:/Classes/ME452 Vehicle Dynamics/00_Submissions"
% 
% rcloneFolder = fcn_CollectSubmissions_setRcloneFolder;
% cloudFolder = 'OneDrivePSU:/Classes/ME452 Vehicle Dynamics/00_Submissions';
% localFolder = fullfile(pwd,'Data','StudentSubmissions');
% archiveFolder = fullfile(pwd,'Data','Archive');
% syncTime = datetime('now');
% 
% [fileContent, ~, ~, timeString, ~] = ...
%     fcn_CollectSubmissions_downloadFolders(rcloneFolder, cloudFolder, localFolder, syncTime, (-1));
% 
% subFolder = [];
% flagArchiveEqualFiles = [];
% 
% Niterations = 1;
% 
% % Do calculation without pre-calculation
% tic;
% for ith_test = 1:Niterations
%     % Call the function
%     totalsCollected = ...
%         fcn_CollectSubmissions_loopOverCollections(...
%         fileContent, localFolder, archiveFolder, timeString, ...
%         (subFolder), (flagArchiveEqualFiles), ([]));
% end
% slow_method = toc;
% 
% % Do calculation with pre-calculation, FAST_MODE on
% tic;
% for ith_test = 1:Niterations
%     % Call the function
%     totalsCollected = ...
%         fcn_CollectSubmissions_loopOverCollections(...
%         fileContent, localFolder, archiveFolder, timeString, ...
%         (subFolder), (flagArchiveEqualFiles), (-1));
% end
% fast_method = toc;
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
% 
% % Plot results as bar chart
% figure(373737);
% clf;
% hold on;
% 
% X = categorical({'Normal mode','Fast mode'});
% X = reordercats(X,{'Normal mode','Fast mode'}); % Forces bars to appear in this exact order, not alphabetized
% Y = [slow_method fast_method ]*1000/Niterations;
% bar(X,Y)
% ylabel('Execution time (Milliseconds)')
% 
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));


%% BUG cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ____  _    _  _____
% |  _ \| |  | |/ ____|
% | |_) | |  | | |  __    ___ __ _ ___  ___  ___
% |  _ <| |  | | | |_ |  / __/ _` / __|/ _ \/ __|
% | |_) | |__| | |__| | | (_| (_| \__ \  __/\__ \
% |____/ \____/ \_____|  \___\__,_|___/\___||___/
%
% See: http://patorjk.com/software/taag/#p=display&v=0&f=Big&t=BUG%20cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% All bug case figures start with the number 9

% close all;

%% BUG case 90001: calls without a usable figNum errored (B001, W004, 2026-12-08)
% Before the fix, figNum was only set when a 9th input was given that was
% not -1 or [], so these calls stopped at "if figNum<-1". exitCounter is 0,
% so the loop never runs: nothing is downloaded, archived, graded or emailed.
figNum = 90001;
fprintf(1,'Figure %.0f: BUG case, calls without a usable figNum\n',figNum);

bugFolder = fullfile(tempdir,'CollectSubmissions_BUG90001');
bugLocalFolder   = fullfile(bugFolder,'CloudMirror');
bugArchiveFolder = fullfile(bugFolder,'Archive');
if ~isfolder(bugLocalFolder);   mkdir(bugLocalFolder);   end
if ~isfolder(bugArchiveFolder); mkdir(bugArchiveFolder); end

bugRosterTable = table((1:2)', ["a";"b"], 'VariableNames', {'ID','Name'});
bugInputs = {bugRosterTable, 'NotUsed:/exitCounter/is/zero', ...
	bugLocalFolder, bugArchiveFolder, 'Week01_HW01', ...
	@fcn_INTERNAL_gradeAssignment, fullfile(bugFolder,'logFile.csv')};

% 8 inputs (no figNum), figNum = -1 (fast), and figNum = []
listOfOptionalInputs = {{0}, {0, -1}, {0, []}};
for ith_call = 1:length(listOfOptionalInputs)
	updatedRosterTable = fcn_CollectSubmissions_loopOverCollections(...
		bugInputs{:}, listOfOptionalInputs{ith_call}{:});

	% The roster comes back unchanged, since no turn ran
	assert(istable(updatedRosterTable));
	assert(isequal(updatedRosterTable, bugRosterTable));
end

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% Fail conditions
if 1==0

end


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