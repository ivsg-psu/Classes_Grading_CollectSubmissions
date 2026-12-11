% script_test_fcn_CollectSubmissions_gradeExam.m
% tests fcn_CollectSubmissions_gradeExam.m
%
% All cases use made-up students (numbers 1001 and 1002) in a temporary
% folder, so no real roster, submission or cloud folder is touched.

% REVISION HISTORY:
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - wrote the test script, starting with the grading-file name (W005)

% TO-DO:
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu
% - Add cases for the roster columns (score, comments)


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

%% DEMO case: grading files are named after the exam being graded
figNum = 10001;
titleString = sprintf('DEMO case: grading files are named after the exam being graded');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

assignmentString = 'Week10_EXAM2';
[testFolder, rosterTable, ungradedSubmissionTable, cellArrayOfSelections, studentNumbers] = ...
	fcn_INTERNAL_makeFakeExam(assignmentString);

% The function writes into pwd\Data\CloudMirror, so run it from the test folder
oldFolder = cd(testFolder);

%%%%%%%%%%
% Call the function
gradedRosterTable = fcn_CollectSubmissions_gradeExam(...
	assignmentString, rosterTable, ungradedSubmissionTable, cellArrayOfSelections, studentNumbers, ([]));

cd(oldFolder);

% Check variable types
assert(istable(gradedRosterTable));

% Check variable sizes
assert(height(gradedRosterTable) == height(rosterTable));

% Check variable values: one grading file per student, named for this exam
for ith_student = 1:length(studentNumbers)
	thisNumberString = sprintf('%.0d',studentNumbers(ith_student));
	expectedFile = fullfile(testFolder,'Data','CloudMirror',thisNumberString, ...
		sprintf('SUBMISSION_Week10_EXAM2_%s_GRADING.txt',thisNumberString));
	assert(isfile(expectedFile));
	oldNameFile = fullfile(testFolder,'Data','CloudMirror',thisNumberString, ...
		sprintf('SUBMISSION_Week06_EXAM1_%s_GRADING.txt',thisNumberString));
	assert(~isfile(oldNameFile));
end

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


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

%% BUG case 90001: Exam 1 keeps its old grading-file name (W005, 2026-12-11)
% Before the fix the name was always SUBMISSION_Week06_EXAM1_<number>_GRADING.txt.
% Grading Week06_EXAM1 must still give exactly that name.
figNum = 90001;
fprintf(1,'Figure %.0f: BUG case, Exam 1 keeps its old grading-file name\n',figNum);

assignmentString = 'Week06_EXAM1';
[testFolder, rosterTable, ungradedSubmissionTable, cellArrayOfSelections, studentNumbers] = ...
	fcn_INTERNAL_makeFakeExam(assignmentString);

oldFolder = cd(testFolder);
gradedRosterTable = fcn_CollectSubmissions_gradeExam(...
	assignmentString, rosterTable, ungradedSubmissionTable, cellArrayOfSelections, studentNumbers, ([]));
cd(oldFolder);

assert(istable(gradedRosterTable));
for ith_student = 1:length(studentNumbers)
	thisNumberString = sprintf('%.0d',studentNumbers(ith_student));
	expectedFile = fullfile(testFolder,'Data','CloudMirror',thisNumberString, ...
		sprintf('SUBMISSION_Week06_EXAM1_%s_GRADING.txt',thisNumberString));
	assert(isfile(expectedFile));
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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_makeFakeExam
function [testFolder, rosterTable, ungradedSubmissionTable, cellArrayOfSelections, studentNumbers] = ...
	fcn_INTERNAL_makeFakeExam(assignmentString)
% Makes two made-up students, their answers, the answer key and an empty
% grading folder for each, in a new temporary folder. No real data is used.

testFolder = fullfile(tempdir, sprintf('CollectSubmissions_gradeExam_%s', assignmentString));
studentNumbers = [1001; 1002];
for ith_student = 1:length(studentNumbers)
	studentFolder = fullfile(testFolder,'Data','CloudMirror',sprintf('%.0d',studentNumbers(ith_student)));
	if ~isfolder(studentFolder)
		mkdir(studentFolder);
	end
	% Remove grading files left by an earlier run, so the checks are fresh
	oldFiles = dir(fullfile(studentFolder,'*_GRADING.txt'));
	for jth_file = 1:length(oldFiles)
		delete(fullfile(studentFolder, oldFiles(jth_file).name));
	end
end

% Answer key: question 1 is the student number, question 2 any answer
numQuestions = 2;
selections = struct('MenuChar', cell(1,numQuestions), ...
	'Text', cell(1,numQuestions), ...
	'AnswerGradingCorrect', cell(1,numQuestions), ...
	'AnswerGradingPoints', cell(1,numQuestions), ...
	'AnswerGradingType', cell(1,numQuestions), ...
	'AnswerGradingOptions', cell(1,numQuestions));
for ith_question = 1:numQuestions
	selections(ith_question).MenuChar = sprintf('%.0f',ith_question); % numbered questions are graded
	selections(ith_question).Text = sprintf('Question %.0f',ith_question);
	selections(ith_question).AnswerGradingCorrect = 900000000;
	selections(ith_question).AnswerGradingPoints = 1;
	selections(ith_question).AnswerGradingType = 'not empty';
	selections(ith_question).AnswerGradingOptions = {[]};
end
cellArrayOfSelections = {selections; selections};

% Student answers: the first answer is always the student's own number
answers = cell(length(studentNumbers),1);
for ith_student = 1:length(studentNumbers)
	answers{ith_student} = {sprintf('%.0d',studentNumbers(ith_student)), 'some answer'};
end
ungradedSubmissionTable = table(studentNumbers, answers, ...
	'VariableNames', {'StudentNumber','answers'});

% Roster, with empty columns for this assignment's score and comments
emptyCells = cell(length(studentNumbers),1);
rosterTable = table(studentNumbers, emptyCells, emptyCells, ...
	'VariableNames', {'CanvasIDNumber', [assignmentString 'Score'], [assignmentString 'Comments']});
end % Ends fcn_INTERNAL_makeFakeExam
