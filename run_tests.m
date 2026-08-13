% Add source folder to MATLAB path
addpath(genpath("src"));

% Import MATLAB testing framework
import matlab.unittest.TestRunner
import matlab.unittest.plugins.XMLPlugin

% Discover tests
suite = testsuite("tests");

% Create test runner
runner = TestRunner.withTextOutput;

% Generate JUnit XML report for Jenkins
runner.addPlugin(XMLPlugin.producingJUnitFormat("test-results.xml"));

% Run tests
results = runner.run(suite);

% Fail MATLAB execution if any test fails
assertSuccess(results);
