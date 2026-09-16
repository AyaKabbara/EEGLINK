function varargout = eegnet_main(varargin)
% Ensure the repository root and helper folders are available even when
% eegnet_main is launched directly.
rootDir = fileparts(fileparts(mfilename('fullpath')));
if exist(fullfile(rootDir,'eeglink_setup.m'),'file')
    addpath(rootDir);
    eeglink_setup();
end
% eegnet_main MATLAB code for eegnet_main.fig
%      eegnet_main, by `````itself, creates a new eegnet_main or raises the existing
%      singleton*.
%
%      H = eegnet_main returns the handle to a new eegnet_main or the handle to
%      the cexisting singleton*.
%
%      eegnet_main('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in eegnet_main.M with the given input arguments.
%
%      eegnet_main('Property','Value',...) creates a new eegnet_main or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before eegnet_main_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to eegnet_main_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help eegnet_main

% Last Modified by GUIDE v2.5 23-Aug-2021 22:22:23

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @eegnet_main_OpeningFcn, ...
                   'gui_OutputFcn',  @eegnet_main_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before eegnet_main is made visible.
function eegnet_main_OpeningFcn(hObject, eventdata, handles, varargin)
% EEGLINK_ANTIFLICKER: keep legacy GUIDE geometry hidden while the modern layout is applied.
try, set(hObject,'Visible','off'); catch, end
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to eegnet_main (see VARARGIN)
import javax.swing.*
import javax.swing.tree.*;
% Choose default command line output for eegnet_main
handles.output = hObject;
% Update handles structure
eeglink_layout_main(hObject);

% R2026a publication UI: final Help menu labels and project links.
try, set(handles.team_mb,'Label','About & Credits'); catch, end
try, set(handles.site_mb,'Label','GitHub Repository'); catch, end
try
    oldDoc = findall(handles.help_mb,'Type','uimenu','Tag','eeglink_documentation_menu');
    if isempty(oldDoc)
        uimenu(handles.help_mb,'Label','Documentation','Tag','eeglink_documentation_menu', ...
            'Callback',@(~,~) web('https://github.com/AyaKabbara/EEGLINK/wiki','-browser'));
    end
catch
end

guidata(hObject, handles);
try, eeglink_autofit_gui(hObject); catch, end
% R2026a: GUIDE figures are more reliable for embedded modern UI controls
% when opened as normal windows rather than the R2025a+ default docked style.
try, set(handles.figure1,'WindowStyle','normal'); catch, end
movegui(handles.figure1,'center')  

fn = fieldnames(handles);
    
    for i = 1:numel(fn)
        fni = string(fn(i));
        field = handles.(fni);
        try
            set(field,'Units', 'normalized');
        catch
        end
        try
            set(field,'FontUnits','points');
        catch
        end
    end
global fig1;
global jRangeSlider;
global javaImage_subj;
global tree;
global treeModel;
global rootNode;
global plotting_panel;
global info_panel;
global numberSubjects;
global allsubjects;
global alleegs; 
global alleegs_preprocessed;
global alleegs_preprocessed_interp;
global allepochs;
global allepochs_preprocessed;
global allepochs_preprocessed_interp;
global allmodels;
global allnoise;
global alleegs_src;
global allepochs_src;
global alleegs_preprocessed_src;
global allepochs_preprocessed_src;
global alleegs_src_conn;
global allepochs_src_conn;
global alleegs_preprocessed_src_conn;
global allepochs_preprocessed_src_conn;
global GlobalData;
global label_time;
global opaque;
global handelll;


handelll=handles;
% % alleegs=cell array of EEGlab structures.
opaque=handles.text8;
plotting_panel=handles.plot_panel;
label_time=handles.text_time;
info_panel=handles.info_panel;
fig1=handles.axes1;
numberSubjects=0;
allsubjects=struct();
alleegs={};
alleegs_preprocessed={};
allepochs={};
allepochs_preprocessed={};
alleegs_preprocessed_src={};
allepochs_src={};
allepochs_preprocessed_src={};
alleegs_src={};
alleegs_src_conn={};
allepochs_src_conn={};
alleegs_preprocessed_src_conn={};
allepochs_preprocessed_src_conn={};


set(handles.plot_panel,'Visible','off');
set(info_panel,'Visible','off');
% set(info_panel, 'Units', 'normalized', 'position', [0.02 0.05 0.3 0.3]);


% UIWAIT makes opening_window wait for user response (see UIRESUME)
% uiwait(handles.figure1);
% create an axes that spans the whole gui
% ah = axes('unit', 'normalized', 'position', [0 0 1 1]); 
% % import the background image and show it on the axes
% bg = imread('opening_new/opening_new.006.jpeg'); imagesc(bg);
% % prevent plotting over the background and turn the axis off
% set(ah,'handlevisibility','off','visible','off')
% % making sure the background is behind all the other uicontrols
% uistack(ah, 'bottom');


% create top node

[I] = imread('Icons/database_navy1.png');
javaImage_database = im2java(I);
[I] = imread('Icons/subj_navy.png');

% Legacy decorative image removed in R2026a layout.
set(handles.figure1, 'Name', 'EEGLink');
uistack(handles.figure1,'top');
try, eeglink_autofit_gui(handles.figure1); catch, end

% Legacy decorative image removed in R2026a layout.

% Legacy decorative image removed in R2026a layout.

% Legacy decorative image removed in R2026a layout.

javaImage_subj = im2java(I);
rootNode = eeglink_legacy_treenode('root', 'Subjects',[], 0);
rootNode.setIcon(javaImage_database);  
% set treeModel
treeModel = EEGLinkTreeModel( rootNode );
 
% create the tree
parent_tree=handles.uipanel4;
[tree, container] = eeglink_legacy_uitree( 'Root','Subjects', 'Parent',parent_tree); % Parent is ignored
set(container, 'Parent', parent_tree);  
% tree.getTree.setBackground(java.awt.Color(0.94,0.94,0.94));
tree.setModel( treeModel );
tree.UI.Parent=parent_tree;
eeglink_fit_tree_to_panel(tree,parent_tree);
try
    set(parent_tree,'SizeChangedFcn',@(src,evt)eeglink_fit_tree_to_panel(tree,src));
catch
end
try, uistack(tree.UI,'top'); catch, end
tree.setSelectedNode(rootNode );
try, expand(rootNode.UI); catch, end
% R2026a: use a native MATLAB context menu.  The old Java JTree/JPopupMenu
% callbacks no longer fire for the modern uitree.  Context menus on trees are
% supported directly and expose the right-clicked TreeNode.
try
    figTree = ancestor(tree.UI,'figure');
    cmTree = uicontextmenu(figTree);
    cmTree.ContextMenuOpeningFcn = @(src,evt)modernTreeContextMenu(src,evt,tree);
    tree.UI.ContextMenu = cmTree;
catch ME
    warning('EEGLINK:TreeContextMenu','Could not initialize tree context menu: %s',ME.message);
end

% Final layout must run after the modern tree exists.
try
    eeglink_layout_main(hObject,tree);
catch
end

% Restore the original LEFT-click behaviour through the compatibility shim.
% This updates the signal and information panels when the selected tree node
% changes; Pass 8 restored right-click only.
try
    jtreeCompat = tree.getTree;
    set(jtreeCompat,'MouseClickedCallback',{@mouseClickedCallback,[]});
catch ME
    warning('EEGLINK:TreeLeftClick','Could not initialize tree left-click callback: %s',ME.message);
end

% Apply the plain R2026a layout after the modern tree exists.
try, eeglink_ui_main_v25(handles,tree); catch ME, warning('EEGLINK:MainLayout','%s',ME.message); end
% Scalp EEG microstate segmentation is a study-level analysis distinct from
% Brain Network States, which operate on dynamic source-connectivity edges.
try
    oldMicro=findall(handles.study_mb,'Type','uimenu','Tag','EEGLINK_SCALP_MICROSTATES');
    delete(oldMicro);
    uimenu(handles.study_mb,'Label','Scalp Microstates','Tag','EEGLINK_SCALP_MICROSTATES', ...
        'Separator','on','Callback',@(s,e)eeglink_scalp_microstates());
catch ME
    warning('EEGLINK:MicrostateMenu','Could not add Scalp Microstates to Study menu: %s',ME.message);
end
try, set(handles.figure1,'Visible','on'); drawnow; catch, end

% Load Brainstorm-compatible global MRI state when available.
% GlobalData.mat is not required for the main EEGLINK GUI; it is used
% later by MRI/FreeSurfer normalization routines.
rootDir = getappdata(0, 'EEGLINK_ROOT');
if isempty(rootDir) || ~isfolder(rootDir)
    rootDir = fileparts(fileparts(mfilename('fullpath')));
end
globalDataFile = fullfile(rootDir, 'data', 'GlobalData.mat');
if isfile(globalDataFile)
    S = load(globalDataFile);
    if isfield(S, 'GlobalData')
        GlobalData = S.GlobalData;
    else
        fn = fieldnames(S);
        if ~isempty(fn)
            GlobalData = S.(fn{1});
        else
            GlobalData = struct('Mri', struct([]));
        end
    end
else
    GlobalData = struct('Mri', struct([]));
    warning('EEGLINK:MissingGlobalData', ...
        ['data/GlobalData.mat was not found. The main GUI can run, but ' ...
         'MRI/FreeSurfer normalization features that depend on this Brainstorm state may be unavailable until the EEGLINK data package is restored.']);
end
uistack(handles.figure1,'top');

function New_callback(jButtonNew, eventData)
    % The following comments refer to the case of Alt-Shift-b
    Form_New();
    
function modernTreeContextMenu(cm,eventData,tree)
% Native R2026a context menu for the EEGLINK database tree.
% Recreates the actions that were previously implemented with Java Swing.
try
    delete(cm.Children);
catch
end

node = [];
try
    uiNode = eventData.InteractionInformation.Node;
    if ~isempty(uiNode) && isprop(uiNode,'NodeData')
        node = uiNode.NodeData;
    end
catch
end
if isempty(node) || ~isa(node,'EEGLinkTreeNode')
    try, cm.Visible = 'off'; catch, end
    return;
end

% Keep right-clicked node selected, matching the old JTree behavior.
try, tree.setSelectedNode(node); catch, end
nodeName = char(node.getName);

% Root/database actions
if strcmp(nodeName,'Subjects') || strcmp(nodeName,'Database')
    uimenu(cm,'Text','Preprocess','MenuSelectedFcn',@(s,e)Preprocess_manysubjects(s,e,node,[]));
    uimenu(cm,'Text','Reconstruct sources','MenuSelectedFcn',@(s,e)Reconstruct_manysubjects(s,e,node,[]));
    uimenu(cm,'Text','Compute connectivity','MenuSelectedFcn',@(s,e)Connectivity_manysubjects(s,e,node,[]));
    return;
end

% Subject actions
if startsWith(nodeName,'S_')
    uimenu(cm,'Text','Import EEG','MenuSelectedFcn',@(s,e)Import_EEG(s,e,node,[]));
    uimenu(cm,'Text','Preprocessing','MenuSelectedFcn',@(s,e)Preprocess_segments(s,e,node,[]));
    uimenu(cm,'Text','Reconstruct sources','MenuSelectedFcn',@(s,e)Reconstruct_segments(s,e,node,[]));
    uimenu(cm,'Text','Compute connectivity','MenuSelectedFcn',@(s,e)Connectivity_segments(s,e,node,[]));
    uimenu(cm,'Text','Delete subject','Separator','on','MenuSelectedFcn',@(s,e)Delete_subject(s,e,node));
    return;
end

if strcmp(nodeName,'Noise covariance matrix')
    uimenu(cm,'Text','Plot matrix','MenuSelectedFcn',@(s,e)Plot_matrix(s,e,node));
    return;
end

bands = {'Alpha','Delta','Theta','Beta','Gamma','Broadband','Custom'};

if any(strcmp(nodeName,bands))
    uimenu(cm,'Text','Plot matrix','MenuSelectedFcn',@(s,e)Plot_matrix(s,e,node));
    uimenu(cm,'Text','Visualize network','MenuSelectedFcn',@(s,e)Plot_network(s,e,node));
    uimenu(cm,'Text','Quantify graph','MenuSelectedFcn',@(s,e)Plot_graph(s,e,node));
    uimenu(cm,'Text','Save Matrix (.mat)','Separator','on','MenuSelectedFcn',@(s,e)save_clicked(s,e,node));
    return;
end

if strcmp(nodeName,'Connectivity')
    uimenu(cm,'Text','Delete all connectivity matrices','MenuSelectedFcn',@(s,e)delete_clicked(s,e,node));
    return;
end

if strcmp(nodeName,'EEG_preprocessed')
    uimenu(cm,'Text','Scalp microstate segmentation','MenuSelectedFcn',@(s,e)eeglink_scalp_microstates(node));
    uimenu(cm,'Text','Divide into epochs','MenuSelectedFcn',@(s,e)Segment_EEG(s,e,node));
    uimenu(cm,'Text','Plot in a new window','MenuSelectedFcn',@(s,e)Plot_new_window(s,e,node));
    uimenu(cm,'Text','Use this for noise covariance calculation','MenuSelectedFcn',@(s,e)NoiseCovariance_calculation(s,e,node));
    uimenu(cm,'Text','Reconstruct sources','MenuSelectedFcn',@(s,e)Reconstruct_sources(s,e,node));
    uimenu(cm,'Text','Quality of the preprocessing','MenuSelectedFcn',@(s,e)Info_preprocessing(s,e,node));
    uimenu(cm,'Text','Save preprocessed EEG (.mat)','MenuSelectedFcn',@(s,e)save_clicked(s,e,node));
    uimenu(cm,'Text','Delete preprocessed EEG','Separator','on','MenuSelectedFcn',@(s,e)Delete_EEG(s,e,node));
    return;
end

if strcmp(nodeName,'EEG')
    uimenu(cm,'Text','Scalp microstate segmentation','MenuSelectedFcn',@(s,e)eeglink_scalp_microstates(node));
    uimenu(cm,'Text','Pre-process EEG','MenuSelectedFcn',@(s,e)PreProcess_EEG(s,e,node));
    uimenu(cm,'Text','Plot in a new window','MenuSelectedFcn',@(s,e)Plot_new_window(s,e,node));
    uimenu(cm,'Text','Divide into epochs','MenuSelectedFcn',@(s,e)Segment_EEG(s,e,node));
    uimenu(cm,'Text','Use for noise covariance calculation','MenuSelectedFcn',@(s,e)NoiseCovariance_calculation(s,e,node));
    uimenu(cm,'Text','Reconstruct sources','MenuSelectedFcn',@(s,e)Reconstruct_sources(s,e,node));
    uimenu(cm,'Text','Delete EEG','Separator','on','MenuSelectedFcn',@(s,e)Delete_EEG(s,e,node));
    return;
end

if startsWith(nodeName,'Epoch_')
    uimenu(cm,'Text','Scalp microstate segmentation','MenuSelectedFcn',@(s,e)eeglink_scalp_microstates(node));
    % If the epoch already comes from EEG_preprocessed, it is already clean.
    % Otherwise use the modern EEGLAB + ICLabel preprocessing form.
    try
        epochParentName = char(node.getParent.getName);
    catch
        epochParentName = '';
    end
    if ~strcmp(epochParentName,'EEG_preprocessed')
        uimenu(cm,'Text','Pre-process epoch','MenuSelectedFcn',@(s,e)PreProcess_EEG(s,e,node));
    end
    uimenu(cm,'Text','Plot in a new window','MenuSelectedFcn',@(s,e)Plot_new_window(s,e,node));
    uimenu(cm,'Text','Use for noise covariance calculation','MenuSelectedFcn',@(s,e)NoiseCovariance_calculation(s,e,node));
    uimenu(cm,'Text','Reconstruct sources','MenuSelectedFcn',@(s,e)Reconstruct_sources(s,e,node));
    uimenu(cm,'Text','Save epoch (.mat)','MenuSelectedFcn',@(s,e)save_clicked(s,e,node));
    uimenu(cm,'Text','Delete epoch','Separator','on','MenuSelectedFcn',@(s,e)Delete_segment(s,e,node));
    return;
end

if startsWith(nodeName,'Preprocessed')
    uimenu(cm,'Text','Plot in a new window','MenuSelectedFcn',@(s,e)Plot_new_window(s,e,node));
    uimenu(cm,'Text','Use for noise covariance calculation','MenuSelectedFcn',@(s,e)NoiseCovariance_calculation(s,e,node));
    uimenu(cm,'Text','Reconstruct sources','MenuSelectedFcn',@(s,e)Reconstruct_sources(s,e,node));
    uimenu(cm,'Text','Quality of the preprocessing','MenuSelectedFcn',@(s,e)Info_preprocessing(s,e,node));
    uimenu(cm,'Text','Save preprocessed epoch (.mat)','MenuSelectedFcn',@(s,e)save_clicked(s,e,node));
    uimenu(cm,'Text','Delete epoch','Separator','on','MenuSelectedFcn',@(s,e)Delete_pre_segment(s,e,node));
    return;
end

if startsWith(nodeName,'Reconstructed')
    uimenu(cm,'Text','Plot in a new window','MenuSelectedFcn',@(s,e)Plot_new_window(s,e,node));
    uimenu(cm,'Text','Compute connectivity','MenuSelectedFcn',@(s,e)Compute_connectivity(s,e,node));
    uimenu(cm,'Text','Save reconstructed signals (.mat)','MenuSelectedFcn',@(s,e)save_clicked(s,e,node));
    uimenu(cm,'Text','Delete','Separator','on','MenuSelectedFcn',@(s,e)delete_clicked(s,e,node));
    return;
end

% No actions for this node type.
try, cm.Visible = 'off'; catch, end

function mousePressedCallback(hTree, eventData, jmenu)
   if eventData.isMetaDown  % right-click is like a Meta-button
      % Get the clicked node 
      clickX = eventData.getX;
      clickY = eventData.getY;
      jtree = eventData.getSource;
      treePath = jtree.getPathForLocation(clickX, clickY);
         
      if(get(jmenu,'ComponentCount')>0)
          for nItems=1:get(jmenu,'ComponentCount')
          jmenu.remove(0);           
          end

      end
          
      try
         % Modify the context menu or some other element
         % based on the clicked node. 
         
% %          start by deleting all items

         node = treePath.getLastPathComponent;
         nodeName = char(node.getName);
         
         if(strcmp(nodeName,'Subjects'))||(strcmp(nodeName,'Database'))
             % %              A menu for a subject
             menuItem1 = javax.swing.JMenuItem('Preprocess');
             menuItem2 = javax.swing.JMenuItem('Reconstruct sources');
             menuItem3 = javax.swing.JMenuItem('Compute connectivity');
             menuItem4 = javax.swing.JMenuItem('Delete');
   
             jmenu.add(menuItem1);
             jmenu.add(menuItem2);
             jmenu.add(menuItem3);
             jmenu.add(menuItem4);

              set(menuItem1,'ActionPerformedCallback',{@Preprocess_manysubjects,node});
              set(menuItem2,'ActionPerformedCallback',{@Reconstruct_manysubjects,node});
              set(menuItem3,'ActionPerformedCallback',{@Connectivity_manysubjects,node});
%              set(menuItem4,'ActionPerformedCallback',{@Connectivity_segments,node});
          end
         
         
         if(strcmp(nodeName(1:2),'S_'))
             % %              A menu for a subject
             menuItem1 = javax.swing.JMenuItem('Import EEG');
             menuItem2 = javax.swing.JMenuItem('Preprocessing');
             menuItem3 = javax.swing.JMenuItem('Reconstruct sources');
            menuItem4 = javax.swing.JMenuItem('Compute connectivity');
             menuItem5 = javax.swing.JMenuItem('Delete subject');
             
             jmenu.add(menuItem1);
             jmenu.add(menuItem2);
             jmenu.add(menuItem3);
             jmenu.add(menuItem4);
jmenu.add(menuItem5);

             set(menuItem1,'ActionPerformedCallback',{@Import_EEG,node,jmenu});
             set(menuItem2,'ActionPerformedCallback',{@Preprocess_segments,node});
             set(menuItem3,'ActionPerformedCallback',{@Reconstruct_segments,node});
             set(menuItem4,'ActionPerformedCallback',{@Connectivity_segments,node});
             set(menuItem5,'ActionPerformedCallback',{@Delete_subject,node});
         end
         
         
          if(strcmp(nodeName,'Noise covariance matrix'))
             % %              A menu for a subject
             menuItem1 = javax.swing.JMenuItem('Plot matrix');
             menuItem2 = javax.swing.JMenuItem('Delete Matrix');
             jmenu.add(menuItem1);
             jmenu.add(menuItem2);
             set(menuItem1,'ActionPerformedCallback',{@Plot_matrix,node});
%              set(menuItem2,'ActionPerformedCallback',{@Plot_network,node});
%              set(menuItem3,'ActionPerformedCallback',{@Reconstruct_segments,node});
            end
      
         
            if((strcmp(nodeName,'Alpha'))||(strcmp(nodeName,'Delta'))||(strcmp(nodeName,'Theta'))||(strcmp(nodeName,'Beta'))||(strcmp(nodeName,'Gamma'))||(strcmp(nodeName,'Broadband'))||(strcmp(nodeName,'Custom')))
             % %              A menu for a subject
             menuItem1 = javax.swing.JMenuItem('Plot matrix');
             menuItem2 = javax.swing.JMenuItem('Visualize network');
             menuItem3 = javax.swing.JMenuItem('Quantify graph');
             menuItem4 = javax.swing.JMenuItem('Save Matrix (.mat)');
%              menuItem5 = javax.swing.JMenuItem('Delete Matrix');
             
             jmenu.add(menuItem1);
             jmenu.add(menuItem2);
             jmenu.add(menuItem3);
             jmenu.add(menuItem4);
%              jmenu.add(menuItem5);

             set(menuItem1,'ActionPerformedCallback',{@Plot_matrix,node});
             set(menuItem2,'ActionPerformedCallback',{@Plot_network,node});
              set(menuItem3,'ActionPerformedCallback',{@Plot_graph,node});
             set(menuItem4,'ActionPerformedCallback',{@save_clicked,node});
%              set(menuItem5,'ActionPerformedCallback',{@delete_clicked,node});

            end
            if(strcmp(nodeName,'Connectivity'))
             % %              A menu for a subject
             menuItem1 = javax.swing.JMenuItem('Delete all connectivity matrices');                        
             jmenu.add(menuItem1);            
             set(menuItem1,'ActionPerformedCallback',{@delete_clicked,node});
            

            end
         if(strcmp(nodeName,'EEG_preprocessed'))
             menuItem1 = javax.swing.JMenuItem('Plot in a new window');
             menuItem2 = javax.swing.JMenuItem('Use this for noise covariance calculation');
             menuItem3 = javax.swing.JMenuItem('Reconstruct sources'); 
             menuItem4 = javax.swing.JMenuItem('Quality of the preprocessing'); 
             
             menuItem5 = javax.swing.JMenuItem('Save preprocessed EEG (.mat)');
             menuItem6 = javax.swing.JMenuItem('Delete preprocessed EEG');

             jmenu.add(menuItem1);
             jmenu.add(menuItem2);
           jmenu.add(menuItem3);
             jmenu.add(menuItem4);
             jmenu.add(menuItem5);
             jmenu.addSeparator;
             jmenu.add(menuItem6);

             set(menuItem1,'ActionPerformedCallback',{@Plot_new_window,node});
             set(menuItem2,'ActionPerformedCallback',{@NoiseCovariance_calculation,node});
             set(menuItem3,'ActionPerformedCallback',{@Reconstruct_sources,node});
             set(menuItem4,'ActionPerformedCallback',{@Info_preprocessing,node});

             set(menuItem5,'ActionPerformedCallback',{@save_clicked,node});
              set(menuItem6,'ActionPerformedCallback',{@Delete_EEG,node});

         end
          if(strcmp(nodeName,'EEG'))
             menuItem1 = javax.swing.JMenuItem('Pre-process EEG');
             menuItem2 = javax.swing.JMenuItem('Plot in a new window');
             menuItem3 = javax.swing.JMenuItem('Divide into epochs');
             menuItem4 = javax.swing.JMenuItem('Use for noise covariance calculation');
             menuItem5 = javax.swing.JMenuItem('Reconstruct sources');  
             menuItem6 = javax.swing.JMenuItem('Delete EEG');
             jmenu.add(menuItem1);
             jmenu.add(menuItem2);
             jmenu.add(menuItem3);
                          jmenu.add(menuItem4);

             jmenu.add(menuItem5);
             jmenu.addSeparator;
             jmenu.add(menuItem6);
             set(menuItem1,'ActionPerformedCallback',{@PreProcess_EEG,node});
             set(menuItem2,'ActionPerformedCallback',{@Plot_new_window,node});
             set(menuItem3,'ActionPerformedCallback',{@Segment_EEG,node});
             set(menuItem4,'ActionPerformedCallback',{@NoiseCovariance_calculation,node});

              set(menuItem5,'ActionPerformedCallback',{@Reconstruct_sources,node});
             set(menuItem6,'ActionPerformedCallback',{@Delete_EEG,node});
% %              A menu for a subject
          else
           
             if(startsWith(nodeName,'Epoch_'))
             menuItem1 = javax.swing.JMenuItem('Pre-process epoch');
             menuItem2 = javax.swing.JMenuItem('Plot in a new window');
             menuItem3 = javax.swing.JMenuItem('Use for noise covariance calculation');

             menuItem4 = javax.swing.JMenuItem('Reconstruct sources');  
            menuItem5 = javax.swing.JMenuItem('Save epoch (.mat)');  

             menuItem6 = javax.swing.JMenuItem('Delete epoch');
             jmenu.add(menuItem1);
             jmenu.add(menuItem2);
             jmenu.add(menuItem3);
             jmenu.add(menuItem4);
             jmenu.add(menuItem5);

             jmenu.addSeparator;
             jmenu.add(menuItem6);
             set(menuItem1,'ActionPerformedCallback',{@PreProcess_segment,node});
             set(menuItem2,'ActionPerformedCallback',{@Plot_new_window,node});
             set(menuItem3,'ActionPerformedCallback',{@NoiseCovariance_calculation,node});

             set(menuItem4,'ActionPerformedCallback',{@Reconstruct_sources,node});
              set(menuItem5,'ActionPerformedCallback',{@save_clicked,node});

              set(menuItem6,'ActionPerformedCallback',{@Delete_segment,node});
% %              A menu for a subject
             else
      
             if(startsWith(nodeName,'Preprocessed Epoch_'))
             menuItem1 = javax.swing.JMenuItem('Plot in a new window');
             menuItem2 = javax.swing.JMenuItem('Use for noise covariance calculation');
             menuItem3 = javax.swing.JMenuItem('Reconstruct sources');  
             menuItem4 = javax.swing.JMenuItem('Quality of the preprocessing');
             menuItem5 = javax.swing.JMenuItem('Save preprocessed epoch (.mat)');

             menuItem6 = javax.swing.JMenuItem('Delete epoch');
             
             jmenu.add(menuItem1);
             jmenu.add(menuItem2);
             jmenu.add(menuItem3);
                          jmenu.add(menuItem4);
                          jmenu.add(menuItem5);

             jmenu.addSeparator;
             jmenu.add(menuItem6);

             set(menuItem1,'ActionPerformedCallback',{@Plot_new_window,node});
             set(menuItem3,'ActionPerformedCallback',{@Reconstruct_sources,node});
             set(menuItem2,'ActionPerformedCallback',{@NoiseCovariance_calculation,node});
              set(menuItem5,'ActionPerformedCallback',{@save_clicked,node});
              set(menuItem4,'ActionPerformedCallback',{@Info_preprocessing,node});


              set(menuItem6,'ActionPerformedCallback',{@Delete_pre_segment,node});
% %              A menu for a subject
             else
                 
                 if(strcmp(nodeName(1:13),'Reconstructed'))
             menuItem1 = javax.swing.JMenuItem('Plot in a new window');
             menuItem2 = javax.swing.JMenuItem('Compute connectivity');
             menuItem3 = javax.swing.JMenuItem('Save reconstructed signals (.mat)');

             menuItem4 = javax.swing.JMenuItem('Delete');
             jmenu.add(menuItem1);
             jmenu.add(menuItem2);
             jmenu.add(menuItem3);
             
             jmenu.addSeparator;
             jmenu.add(menuItem4);

             set(menuItem1,'ActionPerformedCallback',{@Plot_new_window,node});
             set(menuItem2,'ActionPerformedCallback',{@Compute_connectivity,node});
             set(menuItem3,'ActionPerformedCallback',{@save_clicked,node});
             set(menuItem4,'ActionPerformedCallback',{@delete_clicked,node});

             end
             end
             end
          end
   
      catch
         % clicked location is NOT on top of any node
         % Note: can also be tested by isempty(treePath)
      end
      jtree = eventData.getSource;
      treePath = jtree.getPathForLocation(clickX, clickY);
      jmenu.show(jtree, clickX, clickY);
      jmenu.repaint;
   end

function save_clicked(hObject, eventData,node)
   
global alleegs;
global allsubjects;
global alleegs_preprocessed;
global allepochs;
global allepochs_preprocessed;
global alleegs_src;
global allepochs_src;
global alleegs_preprocessed_src;
global allepochs_preprocessed_src;
global alleegs_src_conn;
global allepochs_src_conn;
global alleegs_preprocessed_src_conn;
global allepochs_preprocessed_src_conn;

node_in=node;
nodeName = char(node.getName);

if(strcmp(nodeName,'Delta'))||(strcmp(nodeName,'Theta'))||(strcmp(nodeName,'Alpha'))||(strcmp(nodeName,'Beta'))||(strcmp(nodeName,'Gamma'))||(strcmp(nodeName,'Custom'))||(strcmp(nodeName,'Broadband'))
                 band = char(node.getName);
% % Theta, beta,... etc

                % % parent=static or dynamic
                subjectParent=node.getParent;
                staticordynamic=char(subjectParent.getName);
                % % parent= reconstructed signal
                subjectParent=subjectParent.getParent;
                subjectParent=subjectParent.getParent;

                nodeName=char(subjectParent.getName);
                node=subjectParent;
                
                if(strcmp(nodeName,'Reconstructed EEG'))
                 subjectParent=node.getParent;
                 subjectname=char(subjectParent.getName);
                 subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                 subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};
                 data=alleegs_src_conn{subjIndex}; 
                    else
                if(strcmp(nodeName(1:19),'Reconstructed Epoch'))
                 subjectParent=node.getParent;
                 subjectParent=subjectParent.getParent;
                 subjectParent=subjectParent.getParent;
                 subjectname=char(subjectParent.getName);
                 subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                 subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};
                 number=str2num(nodeName(21:end));
                 data=allepochs_src_conn{subjIndex,number};  
                 
                else
                          if(strcmp(nodeName,'Reconstructed Preprocessed EEG'))
                     subjectParent=node.getParent;
                     subjectParent=subjectParent.getParent;       
                     subjectname=char(subjectParent.getName);
                     subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                     subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};

                     data=alleegs_preprocessed_src_conn{subjIndex};
                          else
                       if(strcmp(nodeName(1:32),'Reconstructed Preprocessed Epoch'))
                         subjectParent=node.getParent;
                         subjectParent=subjectParent.getParent; 
                         subjectParent=subjectParent.getParent;  
                         subjectParent=subjectParent.getParent;  
                         subjectname=char(subjectParent.getName);
                         subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                         subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};
                         number=str2num(nodeName(34:end));
                         data=allepochs_preprocessed_src_conn{subjIndex,number};
                       end
                          end

                end
            end

          
                 if(strcmp(staticordynamic,'Static'))
                 data=data.conn.static;
                 switch (band)
                     case 'Alpha'
                         mat=data.alpha;
                     case 'Theta'
                        mat=data.theta;
                     case 'Gamma'
                        mat=data.gamma;
                     case 'Beta'
                        mat=data.beta;
                     case 'Delta'
                        mat=data.delta;
                      case 'Broadband'
                        mat=data.bb;
                        case 'Custom'
                        mat=data.custom;
                 end
                                   uisave('mat');


                 else
                     
                     
                  data=data.conn.dynamic;
                  switch (band)
                     case 'Alpha'
                         mat=data.alpha;
                     case 'Theta'
                        mat=data.theta;
                     case 'Gamma'
                        mat=data.gamma;
                     case 'Beta'
                        mat=data.beta;
                     case 'Delta'
                        mat=data.delta;
                      case 'Broadband'
                        mat=data.bb;
                        case 'Custom'
                        mat=data.custom;
                  end
                  
% %                   save the matrix
                    uisave('mat');
                  end
         
          else
          node=node_in;
           
          nodeName = char(node.getName);
                
          if(strcmp(nodeName,'EEG_preprocessed'))
             subjectParent=node.getParent;
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
             EEG=alleegs_preprocessed{subjIndex};
             data=EEG.data;
             uisave('data');
           
          else
         
         if(startsWith(nodeName,'Epoch_'))
             subjectParent=node.getParent;
             subjectParent=subjectParent.getParent;
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
             number=str2double(nodeName(7:end));
             EEG=allepochs{subjIndex,number};
           data=EEG.data;
             uisave('data');
         else
         
             if(startsWith(nodeName,'Preprocessed Epoch_'))
             subjectParent=node.getParent;
             subjectParent=subjectParent.getParent;
             subjectParent=subjectParent.getParent;
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
             number=str2num(nodeName(20:end));
             EEG=allepochs_preprocessed{subjIndex,number};
             data=EEG.data;
             uisave('data');
             
             else
                 if(strcmp(nodeName,'Reconstructed EEG'))
                     subjectParent=node.getParent;
                     subjectname=char(subjectParent.getName);
                     subjectname=subjectname(3:end);
                    % %          index of the subject to show its eeg in the figure
                     subjIndex=find(strcmp(allsubjects.names, subjectname));
                    %              pathfile= allsubjects.paths{subjIndex};
                     sigsrc=alleegs_src{subjIndex};
                     uisave('sigsrc');

else

                 if(strcmp(nodeName(1:19),'Reconstructed Epoch'))
                 subjectParent=node.getParent;
                 subjectParent=subjectParent.getParent;
                 subjectParent=subjectParent.getParent;
                 subjectname=char(subjectParent.getName);
                 subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                 subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};
                 number=str2num(nodeName(21:end));
                 sigsrc=allepochs_src{subjIndex,number};  
                 uisave('sigsrc');

                else
                          if(strcmp(nodeName,'Reconstructed Preprocessed EEG'))
                     subjectParent=node.getParent;
                     subjectParent=subjectParent.getParent;       
                     subjectname=char(subjectParent.getName);
                     subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                     subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};

                     sigsrc=alleegs_preprocessed_src{subjIndex};
                     uisave('sigsrc');

                          else
                       if(strcmp(nodeName(1:32),'Reconstructed Preprocessed Epoch'))
                         subjectParent=node.getParent;
                         subjectParent=subjectParent.getParent; 
                         subjectParent=subjectParent.getParent;  
                         subjectParent=subjectParent.getParent;  
                         subjectname=char(subjectParent.getName);
                         subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                         subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};
                         number=str2num(nodeName(34:end));
                         sigsrc=allepochs_preprocessed_src{subjIndex,number};
                         uisave('sigsrc');

                       end
                          end
                 end
                          

                 end
             end
         end
          end
end

function delete_clicked(hObject, eventData,node)
% %    delete reconstructed signals, or connectivity matrices

global treeModel;
global alleegs;
global allsubjects;
global alleegs_preprocessed;
global allepochs;
global allepochs_preprocessed;
global alleegs_src;
global allepochs_src;
global alleegs_preprocessed_src;
global allepochs_preprocessed_src;
global alleegs_src_conn;
global allepochs_src_conn;
global alleegs_preprocessed_src_conn;
global allepochs_preprocessed_src_conn;

node_in=node;
nodeName = char(node.getName);

if(strcmp(nodeName,'Delta'))||(strcmp(nodeName,'Theta'))||(strcmp(nodeName,'Alpha'))||(strcmp(nodeName,'Beta'))||(strcmp(nodeName,'Gamma'))||(strcmp(nodeName,'Custom'))||(strcmp(nodeName,'Broadband'))
                 band = char(node.getName);
% % Theta, beta,... etc

                % % parent=static or dynamic
                subjectParent=node.getParent;
                staticordynamic=char(subjectParent.getName);
                % % parent= reconstructed signal
                subjectParent=subjectParent.getParent;
                subjectParent=subjectParent.getParent;

                nodeName=char(subjectParent.getName);
                node=subjectParent;
                
                if(strcmp(nodeName,'Reconstructed EEG'))
                 subjectParent=node.getParent;
                 subjectname=char(subjectParent.getName);
                 subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                 subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};
                 data=alleegs_src_conn{subjIndex}; 
                  if(strcmp(staticordynamic,'Static'))
                 switch (band)
                     case 'Alpha'
                         alleegs_src_conn{subjIndex}.conn.static.alpha=[];
                     case 'Theta'
                         alleegs_src_conn{subjIndex}.conn.static.theta=[];
                     case 'Gamma'
                         alleegs_src_conn{subjIndex}.conn.static.gamma=[];
                     case 'Beta'
                         alleegs_src_conn{subjIndex}.conn.static.beta=[];
                     case 'Delta'
                         alleegs_src_conn{subjIndex}.conn.static.delta=[];
                      case 'Broadband'
                         alleegs_src_conn{subjIndex}.conn.static.bb=[];
                        case 'Custom'
                         alleegs_src_conn{subjIndex}.conn.static.custom=[];
                 end


                 else
                     
                     
                  switch (band)
                     case 'Alpha'
                         alleegs_src_conn{subjIndex}.conn.dynamic.alpha=[];
                     case 'Theta'
                         alleegs_src_conn{subjIndex}.conn.dynamic.theta=[];
                     case 'Gamma'
                         alleegs_src_conn{subjIndex}.conn.dynamic.gamma=[];
                     case 'Beta'
                         alleegs_src_conn{subjIndex}.conn.dynamic.beta=[];
                     case 'Delta'
                         alleegs_src_conn{subjIndex}.conn.dynamic.delta=[];
                      case 'Broadband'
                         alleegs_src_conn{subjIndex}.conn.dynamic.bb=[];
                        case 'Custom'
                         alleegs_src_conn{subjIndex}.conn.dynamic.custom=[];
                  end
                  
% %                   save the matrix
                  end
                 
                 
                    else
                if(strcmp(nodeName(1:19),'Reconstructed Epoch'))
                 subjectParent=node.getParent;
                 subjectParent=subjectParent.getParent;
                 subjectParent=subjectParent.getParent;
                 subjectname=char(subjectParent.getName);
                 subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                 subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};
                 number=str2num(nodeName(21:end));
                 data=allepochs_src_conn{subjIndex,number};  
                   if(strcmp(staticordynamic,'Static'))
                 switch (band)
                     case 'Alpha'
                         allepochs_src_conn{subjIndex,number}.conn.static.alpha=[];
                     case 'Theta'
                         allepochs_src_conn{subjIndex,number}.conn.static.theta=[];
                     case 'Gamma'
                         allepochs_src_conn{subjIndex,number}.conn.static.gamma=[];
                     case 'Beta'
                         allepochs_src_conn{subjIndex,number}.conn.static.beta=[];
                     case 'Delta'
                         allepochs_src_conn{subjIndex,number}.conn.static.delta=[];
                      case 'Broadband'
                         allepochs_src_conn{subjIndex,number}.conn.static.bb=[];
                        case 'Custom'
                         allepochs_src_conn{subjIndex,number}.conn.static.custom=[];
                 end


                 else
                     
                     
                  switch (band)
                     case 'Alpha'
                         allepochs_src_conn{subjIndex,number}.conn.dynamic.alpha=[];
                     case 'Theta'
                         allepochs_src_conn{subjIndex,number}.conn.dynamic.theta=[];
                     case 'Gamma'
                         allepochs_src_conn{subjIndex,number}.conn.dynamic.gamma=[];
                     case 'Beta'
                        allepochs_src_conn{subjIndex,number}.conn.dynamic.beta=[];
                     case 'Delta'
                         allepochs_src_conn{subjIndex,number}.conn.dynamic.delta=[];
                      case 'Broadband'
                         allepochs_src_conn{subjIndex,number}.conn.dynamic.bb=[];
                        case 'Custom'
                         allepochs_src_conn{subjIndex,number}.conn.dynamic.custom=[];
                  end
                  
                  end
                else
                          if(strcmp(nodeName,'Reconstructed Preprocessed EEG'))
                     subjectParent=node.getParent;
                     subjectParent=subjectParent.getParent;       
                     subjectname=char(subjectParent.getName);
                     subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                     subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};

                     data=alleegs_preprocessed_src_conn{subjIndex};
                      if(strcmp(staticordynamic,'Static'))
                 switch (band)
                     case 'Alpha'
                         alleegs_preprocessed_src_conn{subjIndex}.conn.static.alpha=[];
                     case 'Theta'
                         alleegs_preprocessed_src_conn{subjIndex}.conn.static.theta=[];
                     case 'Gamma'
                         alleegs_preprocessed_src_conn{subjIndex}.conn.static.gamma=[];
                     case 'Beta'
                         alleegs_preprocessed_src_conn{subjIndex}.conn.static.beta=[];
                     case 'Delta'
                         alleegs_preprocessed_src_conn{subjIndex}.conn.static.delta=[];
                      case 'Broadband'
                         alleegs_preprocessed_src_conn{subjIndex}.conn.static.bb=[];
                        case 'Custom'
                         alleegs_preprocessed_src_conn{subjIndex}.conn.static.custom=[];
                 end


                 else
                     
                     
                  switch (band)
                     case 'Alpha'
                         alleegs_preprocessed_src_conn{subjIndex}.conn.dynamic.alpha=[];
                     case 'Theta'
                         alleegs_preprocessed_src_conn{subjIndex}.conn.dynamic.theta=[];
                     case 'Gamma'
                         alleegs_preprocessed_src_conn{subjIndex}.conn.dynamic.gamma=[];
                     case 'Beta'
                         alleegs_preprocessed_src_conn{subjIndex}.conn.dynamic.beta=[];
                     case 'Delta'
                         alleegs_preprocessed_src_conn{subjIndex}.conn.dynamic.delta=[];
                      case 'Broadband'
                         alleegs_preprocessed_src_conn{subjIndex}.conn.dynamic.bb=[];
                        case 'Custom'
                         alleegs_preprocessed_src_conn{subjIndex}.conn.dynamic.custom=[];
                  end
                  
% %                   save the matrix
                  end
                     
                     
                          else
                       if(strcmp(nodeName(1:32),'Reconstructed Preprocessed Epoch'))
                         subjectParent=node.getParent;
                         subjectParent=subjectParent.getParent; 
                         subjectParent=subjectParent.getParent;  
                         subjectParent=subjectParent.getParent;  
                         subjectname=char(subjectParent.getName);
                         subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                         subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};
                         number=str2num(nodeName(34:end));
                         data=allepochs_preprocessed_src_conn{subjIndex,number};
                         
                          if(strcmp(staticordynamic,'Static'))
                 switch (band)
                     case 'Alpha'
                         allepochs_preprocessed_src_conn{subjIndex,number}.conn.static.alpha=[];
                     case 'Theta'
                         allepochs_preprocessed_src_conn{subjIndex,number}.conn.static.theta=[];
                     case 'Gamma'
                         allepochs_preprocessed_src_conn{subjIndex,number}.conn.static.gamma=[];
                     case 'Beta'
                         allepochs_preprocessed_src_conn{subjIndex,number}.conn.static.beta=[];
                     case 'Delta'
                         allepochs_preprocessed_src_conn{subjIndex,number}.conn.static.delta=[];
                      case 'Broadband'
                         allepochs_preprocessed_src_conn{subjIndex,number}.conn.static.bb=[];
                        case 'Custom'
                         allepochs_preprocessed_src_conn{subjIndex,number}.conn.static.custom=[];
                 end


                 else
                     
                     
                  switch (band)
                     case 'Alpha'
                         allepochs_preprocessed_src_conn{subjIndex,number}.conn.dynamic.alpha=[];
                     case 'Theta'
                         allepochs_preprocessed_src_conn{subjIndex,number}.conn.dynamic.theta=[];
                     case 'Gamma'
                         allepochs_preprocessed_src_conn{subjIndex,number}.conn.dynamic.gamma=[];
                     case 'Beta'
                        allepochs_preprocessed_src_conn{subjIndex,number}.conn.dynamic.beta=[];
                     case 'Delta'
                         allepochs_preprocessed_src_conn{subjIndex,number}.conn.dynamic.delta=[];
                      case 'Broadband'
                         allepochs_preprocessed_src_conn{subjIndex,number}.conn.dynamic.bb=[];
                        case 'Custom'
                         allepochs_preprocessed_src_conn{subjIndex,number}.conn.dynamic.custom=[];
                  end
                  
                  end
                       end
                          end

                end
                end 
         
          else
          node=node_in;
           
          nodeName = char(node.getName);
               
                           if(strcmp(nodeName,'Reconstructed EEG'))
                     subjectParent=node.getParent;
                     subjectname=char(subjectParent.getName);
                     subjectname=subjectname(3:end);
                    % %          index of the subject to show its eeg in the figure
                     subjIndex=find(strcmp(allsubjects.names, subjectname));
                    %              pathfile= allsubjects.paths{subjIndex};
                     alleegs_src{subjIndex}=[];
                     alleegs_src_conn{subjIndex}=struct();
                           else
          
                 if(strcmp(nodeName,'Connectivity'))
                     recEpochName=node.getParent;
                     

                    nodeName=char(recEpochName.getName);
                    node=recEpochName;
                
                if(strcmp(nodeName,'Reconstructed EEG'))
                 subjectParent=node.getParent;
                 subjectname=char(subjectParent.getName);
                 subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                 subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};
                 alleegs_src_conn{subjIndex}=struct();
                     
                else
                    if(strcmp(nodeName(1:19),'Reconstructed Epoch'))
                 subjectParent=node.getParent;
                 subjectParent=subjectParent.getParent;
                 subjectParent=subjectParent.getParent;
                 subjectname=char(subjectParent.getName);
                 subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                 subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};
                 number=str2num(nodeName(21:end));
                 allepochs_src_conn{subjIndex,number}=struct();  
                 
                    else
                         if(strcmp(nodeName,'Reconstructed Preprocessed EEG'))
                     subjectParent=node.getParent;
                     subjectParent=subjectParent.getParent;       
                     subjectname=char(subjectParent.getName);
                     subjectname=subjectname(3:end);
                     subjIndex=find(strcmp(allsubjects.names, subjectname));
                     alleegs_preprocessed_src_conn{subjIndex}=struct();
                          else
                       if(strcmp(nodeName(1:32),'Reconstructed Preprocessed Epoch'))
                         subjectParent=node.getParent;
                         subjectParent=subjectParent.getParent; 
                         subjectParent=subjectParent.getParent;  
                         subjectParent=subjectParent.getParent;  
                         subjectname=char(subjectParent.getName);
                         subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                         subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};
                         number=str2num(nodeName(34:end));
                         allepochs_preprocessed_src_conn{subjIndex,number}=struct(); 
                       end
                         end
                    end
                end
else

                 if(strcmp(nodeName(1:19),'Reconstructed Epoch'))
                 subjectParent=node.getParent;
                 subjectParent=subjectParent.getParent;
                 subjectParent=subjectParent.getParent;
                 subjectname=char(subjectParent.getName);
                 subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                 subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};
                 number=str2num(nodeName(21:end));
                 allepochs_src{subjIndex,number}=[];  
                 allepochs_src_conn{subjIndex,number}=struct();

                else
                          if(strcmp(nodeName,'Reconstructed Preprocessed EEG'))
                     subjectParent=node.getParent;
                     subjectParent=subjectParent.getParent;       
                     subjectname=char(subjectParent.getName);
                     subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                     subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};

                     alleegs_preprocessed_src{subjIndex}=[];
                     alleegs_preprocessed_src_conn{subjIndex}=struct();

                          else
                       if(strcmp(nodeName(1:32),'Reconstructed Preprocessed Epoch'))
                         subjectParent=node.getParent;
                         subjectParent=subjectParent.getParent; 
                         subjectParent=subjectParent.getParent;  
                         subjectParent=subjectParent.getParent;  
                         subjectname=char(subjectParent.getName);
                         subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                         subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};
                         number=str2num(nodeName(34:end));
                         allepochs_preprocessed_src{subjIndex,number}=[];
                         allepochs_preprocessed_src_conn{subjIndex,number}=struct();

                       end
                          end
                 end
                          

                 end
                           end
end
             
treeModel.removeNodeFromParent( node_in );
         


function Info_preprocessing(hObject, eventData,node)
global allsubjects;
global alleegs_preprocessed;
global allepochs_preprocessed;

nodeName = char(node.getName);
EEG = [];
subjectname = '';
subjIndex = [];
epochIndex = [];

try
    if strcmp(nodeName,'EEG_preprocessed')
        subjectNode = node.getParent;
        subjectname = char(subjectNode.getName);
        subjectname = erase(subjectname,'S_');
        subjIndex = find(strcmp(allsubjects.names,subjectname),1);
        if ~isempty(subjIndex) && numel(alleegs_preprocessed)>=subjIndex
            EEG = alleegs_preprocessed{subjIndex};
        end
    elseif startsWith(nodeName,'Preprocessed') || startsWith(nodeName,'Epoch_')
        % Walk upward to subject and recover the epoch number from node or parent.
        cur = node;
        while ~isempty(cur)
            nm = char(cur.getName);
            tok = regexp(nm,'Epoch[_ ]?(\d+)','tokens','once');
            if isempty(epochIndex) && ~isempty(tok)
                epochIndex = str2double(tok{1});
            end
            if startsWith(nm,'S_')
                subjectname = nm(3:end);
                break;
            end
            cur = cur.getParent;
        end
        subjIndex = find(strcmp(allsubjects.names,subjectname),1);
        if ~isempty(subjIndex) && ~isempty(epochIndex) && ...
                size(allepochs_preprocessed,1)>=subjIndex && ...
                size(allepochs_preprocessed,2)>=epochIndex
            EEG = allepochs_preprocessed{subjIndex,epochIndex};
        end
    end

    if isempty(EEG) || ~isstruct(EEG)
        msgbox('No preprocessing quality information is available for this dataset.', ...
            'EEGLINK preprocessing quality');
        return;
    end

    badCount = 0;
    removedICs = [];
    if isfield(EEG,'etc') && isfield(EEG.etc,'eeglink_preprocessing')
        P = EEG.etc.eeglink_preprocessing;
        if isfield(P,'bad_channels'), badCount = numel(P.bad_channels); end
        if isfield(P,'removed_ICs'), removedICs = P.removed_ICs; end
    end

    % Estimate interpolation percentage from original channel count.
    originalN = EEG.nbchan;
    if isfield(EEG,'etc') && isfield(EEG.etc,'eeglink_preprocessing') && ...
            isfield(EEG.etc.eeglink_preprocessing,'bad_channels')
        originalN = EEG.nbchan; % after interpolation nbchan is restored
    end
    perc = 100 * badCount / max(1,originalN);

    msgbox(sprintf(['Preprocessing quality\n\n' ...
        'Interpolated/bad channels: %d of %d (%.1f%%)\n' ...
        'Removed ICs: %d'], ...
        badCount,originalN,perc,numel(removedICs)), ...
        'EEGLINK preprocessing quality');

catch ME
    msgbox(sprintf('Preprocessing information could not be displayed:\n%s',ME.message), ...
        'EEGLINK preprocessing quality');
end

function mouseClickedCallback(hTree, eventData, jmenu)
   
global fig1;
global info_panel;
global plotting_panel;
global alleegs;
global allsubjects;
global alleegs_preprocessed;
global allepochs;
global allepochs_preprocessed;
global alleegs_src;
global allepochs_src;
global alleegs_preprocessed_src;
global allepochs_preprocessed_src;
global alleegs_src_conn;
global allepochs_src_conn;
global alleegs_preprocessed_src_conn;
global allepochs_preprocessed_src_conn;
global jRangeSlider;
global jSlider;
global label_time;
global opaque;

      clickX = eventData.getX;
      clickY = eventData.getY;
      jtree = eventData.getSource;
      treePath = jtree.getPathForLocation(clickX, clickY);
      if isempty(treePath), return; end
      % Publication UI freeze: every selection owns its visualization.
      % Remove sliders/colorbars left by the previously selected node.
      try, eeglink_clear_visualization_controls(plotting_panel,fig1); catch, end
      try, set(label_time,'Visible','off'); catch, end

      try
         % Modify the context menu or some other element
         % based on the clicked node. 
         
% %          start by deleting all items

         node = treePath.getLastPathComponent;
%          prop=get(node);
         nodeName = char(node.getName);

         % R2026a compatibility: clicking a subject should immediately show
         % that subject's EEG (when imported) and refresh the Information
         % panel.  Without the old Java click callback the display remained
         % stuck on the previously selected subject.
         if startsWith(nodeName,'S_')
             subjectname = nodeName(3:end);
             subjIndex = find(strcmp(allsubjects.names,subjectname),1);
             if ~isempty(subjIndex) && numel(alleegs) >= subjIndex && ...
                     ~isempty(alleegs{subjIndex}) && isstruct(alleegs{subjIndex}) && ...
                     isfield(alleegs{subjIndex},'data')
                 EEG = alleegs{subjIndex};
                 ViewSignal(EEG.data,fig1,plotting_panel);
                 if isfield(EEG,'srate'), sr=EEG.srate; else, sr=NaN; end
                 WriteInfo(EEG.data,sr,subjectname,info_panel,1);
             else
                 % Do not leave another subject's information on screen.
                 try, delete(findall(info_panel,'Tag','EEGLINK_InfoText')); catch, end
                 try
                     set(info_panel,'Visible','on');
                     uicontrol('Parent',info_panel,'Style','text','Tag','EEGLINK_InfoText', ...
                         'Units','normalized','Position',[0.04 0.05 0.92 0.90], ...
                         'String',sprintf('Subject name: %s\nEEG: not imported',subjectname), ...
                         'HorizontalAlignment','left','FontUnits','points','FontSize',9, ...
                         'BackgroundColor',get(info_panel,'BackgroundColor'));
                 catch
                 end
             end
             drawnow limitrate;
             return;
         end
         
          if(strcmp(nodeName,'Delta'))||(strcmp(nodeName,'Theta'))||(strcmp(nodeName,'Alpha'))||(strcmp(nodeName,'Beta'))||(strcmp(nodeName,'Gamma'))||(strcmp(nodeName,'Custom'))||(strcmp(nodeName,'Broadband'))
                 band = char(node.getName);
% % Theta, beta,... etc

                % % parent=static or dynamic
                subjectParent=node.getParent;
                staticordynamic=char(subjectParent.getName);
                % % parent= reconstructed signal
                subjectParent=subjectParent.getParent;
                subjectParent=subjectParent.getParent;

                nodeName=char(subjectParent.getName);
                node=subjectParent;
if(strcmp(nodeName,'Reconstructed EEG'))
 subjectParent=node.getParent;
 subjectname=char(subjectParent.getName);
 subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
 subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
 data=alleegs_src_conn{subjIndex}; 
else
                if(strcmp(nodeName(1:19),'Reconstructed Epoch'))
                 subjectParent=node.getParent;
                 subjectParent=subjectParent.getParent;
                 subjectParent=subjectParent.getParent;
                 subjectname=char(subjectParent.getName);
                 subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                 subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};
                 number=str2num(nodeName(21:end));
                 data=allepochs_src_conn{subjIndex,number};  
                 
                else
                          if(strcmp(nodeName,'Reconstructed Preprocessed EEG'))
                     subjectParent=node.getParent;
                     subjectParent=subjectParent.getParent;       
                     subjectname=char(subjectParent.getName);
                     subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                     subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};

                     data=alleegs_preprocessed_src_conn{subjIndex};
                          else
                       if(strcmp(nodeName(1:32),'Reconstructed Preprocessed Epoch'))
                         subjectParent=node.getParent;
                         subjectParent=subjectParent.getParent; 
                         subjectParent=subjectParent.getParent;  
                         subjectParent=subjectParent.getParent;  
                         subjectname=char(subjectParent.getName);
                         subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                         subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};
                         number=str2num(nodeName(34:end));
                         data=allepochs_preprocessed_src_conn{subjIndex,number};
                       end
                          end

                end
end


                 if(strcmp(staticordynamic,'Static'))
                 data=data.conn.static;
                 switch (band)
                     case 'Alpha'
                         mat=data.alpha;
                     case 'Theta'
                        mat=data.theta;
                     case 'Gamma'
                        mat=data.gamma;
                     case 'Beta'
                        mat=data.beta;
                     case 'Delta'
                        mat=data.delta;
                      case 'Broadband'
                        mat=data.bb;
                        case 'Custom'
                        mat=data.custom;
                 end
                

                % Publication-clean static connectivity view. Reset the axes so
                % labels/annotations from the previously selected object cannot leak
                % into this matrix (e.g. legacy text below the axes).
                try, cla(fig1,'reset'); catch, cla(fig1); end
                imagesc(fig1,mat);
                axis(fig1,'image');
                grid(fig1,'off');
                colormap(fig1,parula(256));
                colorbar(fig1);

                % Dense 68/148/210 atlas labels are unreadable in the main view.
                % Keep the overview clean with sparse numeric ROI indices; atlas
                % identity remains available from the project/database context.
                nRoi=size(mat,2);
                stride=max(1,ceil(nRoi/8));
                tickIdx=unique([1:stride:nRoi nRoi]);
                set(fig1,'XTick',tickIdx,'YTick',tickIdx, ...
                    'XTickLabel',string(tickIdx),'YTickLabel',string(tickIdx), ...
                    'FontName','Segoe UI','FontSize',9,'Box','off','TickDir','out');
                xlabel(fig1,'ROI index','FontName','Segoe UI','FontSize',10);
                ylabel(fig1,'ROI index','FontName','Segoe UI','FontSize',10);
                title(fig1,sprintf('%s static connectivity',band), ...
                    'FontName','Segoe UI','FontSize',11,'FontWeight','bold');

                % Static matrices need no navigation controls, but the plotting
                % panel itself must remain visible because fig1 is its child.
                % Hide only legacy overlays and dynamic-slider widgets.
                try, set(plotting_panel,'Visible','on'); catch, end
                try, set(opaque,'Visible','off'); catch, end
                try, set(label_time,'Visible','off'); catch, end
                try, delete(findall(plotting_panel,'Tag','EEGLINK_DYN_SLIDER')); catch, end
                try, set(fig1,'Visible','on','Units','normalized','Position',[0.10 0.12 0.76 0.78]); catch, end
                try
                    jRangeSlider.setVisible(false);
                catch
                end
                try
                    jSlider.setVisible(false);
                catch
                end
                % % number of samples, pathfile
                eeglink_write_info_panel(info_panel, ...
                    {'Subject','Type','Number of ROIs'}, ...
                    {subjectname,'Static connectivity matrix',num2str(size(mat,2))});
                 else
                     
                     
                  data=data.conn.dynamic;
                  switch (band)
                     case 'Alpha'
                         mat=data.alpha;
                     case 'Theta'
                        mat=data.theta;
                     case 'Gamma'
                        mat=data.gamma;
                     case 'Beta'
                        mat=data.beta;
                     case 'Delta'
                        mat=data.delta;
                      case 'Broadband'
                        mat=data.bb;
                        case 'Custom'
                        mat=data.custom;
                  end
                  
                  
                % Native MATLAB slider (R2026a-safe).  Avoid JAVACOMPONENT and
                % reserve a clean bottom strip for dynamic-window navigation.
                numberWindows=size(mat,1);
                try, delete(findall(plotting_panel,'Tag','EEGLINK_DYN_SLIDER')); catch, end
                try, set(fig1,'Units','normalized','Position',[0.10 0.23 0.76 0.66]); catch, end
                try
                    set(label_time,'Units','normalized','Position',[0.26 0.135 0.48 0.035], ...
                        'HorizontalAlignment','center','FontName','Segoe UI','FontSize',10, ...
                        'FontWeight','bold','BackgroundColor',[1 1 1]);
                catch
                end
                jSlider=uicontrol('Parent',plotting_panel,'Style','slider','Units','normalized', ...
                    'Position',[0.24 0.075 0.52 0.030],'Min',1,'Max',max(1,numberWindows), ...
                    'Value',1,'Tag','EEGLINK_DYN_SLIDER','BackgroundColor',[0.96 0.97 0.99]);
                uicontrol('Parent',plotting_panel,'Style','text','Units','normalized', ...
                    'Position',[0.195 0.070 0.035 0.032],'String','1','Tag','EEGLINK_DYN_SLIDER', ...
                    'FontName','Segoe UI','FontSize',9,'BackgroundColor',[1 1 1], ...
                    'ForegroundColor',[0.35 0.40 0.48]);
                uicontrol('Parent',plotting_panel,'Style','text','Units','normalized', ...
                    'Position',[0.77 0.070 0.055 0.032],'String',num2str(numberWindows), ...
                    'Tag','EEGLINK_DYN_SLIDER','FontName','Segoe UI','FontSize',9, ...
                    'BackgroundColor',[1 1 1],'ForegroundColor',[0.35 0.40 0.48]);
   
% %                 find initial time
         node = treePath.getLastPathComponent;

                 dynorstat=node.getParent;
                 connecti=dynorstat.getParent;   
                 initialEpoch=connecti.getParent;       

                 rec_epoch_name=char(initialEpoch.getName);
                 nodeName=rec_epoch_name;
                 node=initialEpoch;
                 
                 if(strcmp(nodeName,'Reconstructed EEG'))
                     subjectParent=node.getParent;
                     subjectname=char(subjectParent.getName);
                     subjectname=subjectname(3:end);
                    % %          index of the subject to show its eeg in the figure
                     subjIndex=find(strcmp(allsubjects.names, subjectname));
                    %              pathfile= allsubjects.paths{subjIndex};
                     sigsrc=alleegs_src{subjIndex}; 
else

                 if(strcmp(nodeName(1:19),'Reconstructed Epoch'))
                 subjectParent=node.getParent;
                 subjectParent=subjectParent.getParent;
                 subjectParent=subjectParent.getParent;
                 subjectname=char(subjectParent.getName);
                 subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                 subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};
                 number=str2num(nodeName(21:end));
                 sigsrc=allepochs_src{subjIndex,number};  
                 
                else
                          if(strcmp(nodeName,'Reconstructed Preprocessed EEG'))
                     subjectParent=node.getParent;
                     subjectParent=subjectParent.getParent;       
                     subjectname=char(subjectParent.getName);
                     subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                     subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};

                     sigsrc=alleegs_preprocessed_src{subjIndex};
                          else
                       if(strcmp(nodeName(1:32),'Reconstructed Preprocessed Epoch'))
                         subjectParent=node.getParent;
                         subjectParent=subjectParent.getParent; 
                         subjectParent=subjectParent.getParent;  
                         subjectParent=subjectParent.getParent;  
                         subjectname=char(subjectParent.getName);
                         subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                         subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};
                         number=str2num(nodeName(34:end));
                         sigsrc=allepochs_preprocessed_src{subjIndex,number};
                       end
                          end
                 end
                          

                 end
              srate=alleegs{subjIndex}.srate;

                numberInitWindows=size(sigsrc,2);
                All_time=numberInitWindows/srate;
                stepWindow= (All_time/numberWindows);
                beginningTime=0;
                endTime=stepWindow;
                set(label_time,'String',sprintf('Time window: %.3f – %.3f s',beginningTime,endTime), ...
                    'Visible','on','BackgroundColor',[1 1 1],'ForegroundColor',[0.20 0.25 0.32], ...
                    'FontName','Segoe UI','FontSize',10,'FontWeight','bold');

                if numberWindows>1
                    set(jSlider,'SliderStep',[1/(numberWindows-1), min(10/(numberWindows-1),1)]);
                end
                set(jSlider,'Callback',{@jSlider_change,mat,stepWindow,fig1,jSlider});
                imagesc(fig1,squeeze(mat(1,:,:)));
                axes(fig1) %select the current axes, the h holds the han
                colorbar

                % Dense atlas labels made the matrix unreadable (68/148/210 ROIs).
                % Use sparse numeric ROI indices in the overview; the Database/Info
                % panel still carries the atlas context.
                nRoi=size(mat,2);
                stride=max(1,ceil(nRoi/8));
                tickIdx=unique([1:stride:nRoi nRoi]);
                set(fig1,'XTick',tickIdx,'YTick',tickIdx, ...
                    'XTickLabel',string(tickIdx),'YTickLabel',string(tickIdx), ...
                    'FontName','Segoe UI','FontSize',9,'Box','off','TickDir','out');
                axis(fig1,'image');
                grid(fig1,'off');
                xlabel(fig1,'ROI index','FontName','Segoe UI','FontSize',10);
                ylabel(fig1,'ROI index','FontName','Segoe UI','FontSize',10);
                title(fig1,sprintf('%s dynamic connectivity  •  window 1/%d',band,numberWindows), ...
                    'FontName','Segoe UI','FontSize',11,'FontWeight','bold');
                set(plotting_panel,'Visible','on');

                eeglink_write_info_panel(info_panel, ...
                    {'Subject','Type','Number of ROIs','Number of windows'}, ...
                    {subjectname,'Dynamic connectivity matrix',num2str(size(mat,2)),num2str(size(mat,1))});

                 end
          
         

          end
           node = treePath.getLastPathComponent;
%          prop=get(node);
         nodeName = char(node.getName);
         
         if(strcmp(nodeName,'EEG'))
             subjectParent=node.getParent;
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
             EEG=alleegs{subjIndex};
              
            ViewSignal(EEG.data,fig1,plotting_panel)
            WriteInfo(EEG.data,EEG.srate,subjectname,info_panel,1)

         end
         if(strcmp(nodeName,'EEG_preprocessed'))
             subjectParent=node.getParent;
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
             EEG=alleegs_preprocessed{subjIndex};
              
            ViewSignal(EEG.data,fig1,plotting_panel)
            WriteInfo(EEG.data,EEG.srate,subjectname,info_panel,1)
         end
         
         if(startsWith(nodeName,'Epoch_'))
             % Epoch_n may belong either to raw EEG or EEG_preprocessed.
             % Resolve from the parent branch so the correct container is used.
             [EEG,subjIndex,subjectname,~,~]=eeglink_resolve_eeg_node(node); %#ok<ASGLU>
             ViewSignal(EEG.data,fig1,plotting_panel)
             WriteInfo(EEG.data,EEG.srate,subjectname,info_panel,1)
         else
         
             if(startsWith(nodeName,'Preprocessed Epoch_'))
             subjectParent=node.getParent;
             subjectParent=subjectParent.getParent;
             subjectParent=subjectParent.getParent;
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
             number=str2num(nodeName(20:end));
             EEG=allepochs_preprocessed{subjIndex,number};
            ViewSignal(EEG.data,fig1,plotting_panel)
            WriteInfo(EEG.data,EEG.srate,subjectname,info_panel,1)
             else
             
             if(strcmp(nodeName,'Reconstructed EEG'))
             subjectParent=node.getParent;
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
             data=alleegs_src{subjIndex};
            ViewSignal(data,fig1,plotting_panel)
             EEG=alleegs{subjIndex};
            WriteInfo(data,EEG.srate,subjectname,info_panel,2)
             else
             
              if(strcmp(nodeName(1:19),'Reconstructed Epoch'))
             subjectParent=node.getParent;
             subjectParent=subjectParent.getParent;
             subjectParent=subjectParent.getParent;
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
             number=str2num(nodeName(21:end));
             data=allepochs_src{subjIndex,number};
             EEG=alleegs{subjIndex};
            ViewSignal(data,fig1,plotting_panel)
            WriteInfo(data,EEG.srate,subjectname,info_panel,2)
              else
             
              if(strcmp(nodeName,'Reconstructed Preprocessed EEG'))
             subjectParent=node.getParent;
             subjectParent=subjectParent.getParent;       
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
             
             data=alleegs_preprocessed_src{subjIndex};
              EEG=alleegs{subjIndex};
            ViewSignal(data,fig1,plotting_panel)
            WriteInfo(data,EEG.srate,subjectname,info_panel,2)
              else
             
             if(strcmp(nodeName(1:32),'Reconstructed Preprocessed Epoch'))
             subjectParent=node.getParent;
             subjectParent=subjectParent.getParent; 
             subjectParent=subjectParent.getParent;  
             subjectParent=subjectParent.getParent;  
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
             number=str2num(nodeName(34:end));
             data=allepochs_preprocessed_src{subjIndex,number};
              EEG=alleegs{subjIndex};
            ViewSignal(data,fig1,plotting_panel)
            WriteInfo(data,EEG.srate,subjectname,info_panel,2)
% %              here
      
             end
             end
              end
              end
             end
             end
         end 
         
 function jSlider_change(hObj, EventData,mat,step,fig1,jSlider)
global label_time;
% Native slider values are continuous: snap to the closest valid window.
win = max(1,min(size(mat,1),round(get(jSlider,'Value'))));
try, set(jSlider,'Value',win); catch, end

imagesc(fig1,squeeze(mat(win,:,:)));
axis(fig1,'image');
grid(fig1,'off');
try
    cb=findall(ancestor(fig1,'figure'),'Type','ColorBar');
    if isempty(cb), colorbar(fig1); end
catch
    colorbar(fig1);
end

nRoi=size(mat,2);
stride=max(1,ceil(nRoi/8));
tickIdx=unique([1:stride:nRoi nRoi]);
set(fig1,'XTick',tickIdx,'YTick',tickIdx, ...
    'XTickLabel',string(tickIdx),'YTickLabel',string(tickIdx), ...
    'FontName','Segoe UI','FontSize',9,'Box','off','TickDir','out');
xlabel(fig1,'ROI index','FontName','Segoe UI','FontSize',10);
ylabel(fig1,'ROI index','FontName','Segoe UI','FontSize',10);
title(fig1,sprintf('Dynamic connectivity  •  window %d/%d',win,size(mat,1)), ...
    'FontName','Segoe UI','FontSize',11,'FontWeight','bold');

beginningTime=step*(win-1);
endTime=step*win;
set(label_time,'String',sprintf('Time window: %.3f – %.3f s',beginningTime,endTime), ...
    'Visible','on','BackgroundColor',[1 1 1],'ForegroundColor',[0.20 0.25 0.32], ...
    'FontName','Segoe UI','FontSize',10,'FontWeight','bold');
 
function Plot_new_window(hObject, eventData,node)
     global allsubjects;       
     global alleegs;
     global alleegs_preprocessed;
     global allepochs;
     global allepochs_preprocessed;
     global alleegs_src;
global allepochs_src;
global alleegs_preprocessed_src;
global allepochs_preprocessed_src;

         nodeName = char(node.getName);
         if(strcmp(nodeName,'EEG'))
% %              Plot EEG in a new window
             subjectParent=node.getParent;
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %              index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
              EEG=alleegs{subjIndex};
              
            f2=figure('Name',['View EEG for subject ' subjectname],'NumberTitle','off');
            % Plot the signal
            numberSamples=size(EEG.data,2);
            numberElectrodes=size(EEG.data,1);
            plot(EEG.data(:,1:numberSamples)','color','k','linewidth',0.01);
            grid on
            axis tight
            
            ylabel('Averaged Value (uV)');
            xlabel('Number of samples ');

%             WriteInfo(eegS,pathfile,subjectname,info_panel)

         else
         
         if(strcmp(nodeName,'EEG_preprocessed'))
% %              Plot EEG in a new window
             subjectParent=node.getParent;
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %              index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
              EEG=alleegs_preprocessed{subjIndex};
             
            f2=figure('Name',['View preprocessed signals for subject ' subjectname],'NumberTitle','off');
            % Plot the signal
            numberSamples=size(EEG.data,2);
            numberElectrodes=size(EEG.data,1);
            plot(EEG.data(:,1:numberSamples)','color','k','linewidth',0.01);
            grid on
            axis tight
            
            ylabel('Averaged Value (uV)');
            xlabel('Number of samples ');

%             WriteInfo(eegS,pathfile,subjectname,info_panel)

         else
        if(startsWith(nodeName,'Epoch_'))
             [EEG,subjIndex,subjectname,~,~]=eeglink_resolve_eeg_node(node); %#ok<ASGLU>
             f2=figure('Name',['View ' nodeName ' for subject ' subjectname],'NumberTitle','off');
             numberSamples=size(EEG.data,2);
             plot(EEG.data(:,1:numberSamples)','color','k','linewidth',0.01);
             grid on; axis tight;
             ylabel('Averaged Value (uV)'); xlabel('Number of samples');
        else 
        
        if(startsWith(nodeName,'Preprocessed Epoch_'))
             subjectParent=node.getParent;
             subjectParent=subjectParent.getParent;
             subjectParent=subjectParent.getParent;
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
             number=str2double(nodeName(20:end));
             EEG=allepochs_preprocessed{subjIndex,number};
            f2=figure('Name',['View' nodeName 'for subject ' subjectname],'NumberTitle','off');
            % Plot the signal
            numberSamples=size(EEG.data,2);
            plot(EEG.data(:,1:numberSamples)','color','k','linewidth',0.01);
            grid on
            axis tight
            
            ylabel('Averaged Value (uV)');
            xlabel('Number of samples ');
        else
            if(strcmp(nodeName,'Reconstructed EEG'))
             subjectParent=node.getParent;
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
             data=alleegs_src{subjIndex};
            f2=figure('Name',['View' nodeName 'for subject ' subjectname],'NumberTitle','off');
            % Plot the signal
           
            plot(data','color','k','linewidth',0.01);
            grid on
            axis tight
            
            ylabel('Averaged Value (uV)');
            xlabel('Number of samples ');

             else
             
              if(strcmp(nodeName(1:19),'Reconstructed Epoch'))
             subjectParent=node.getParent;
             subjectParent=subjectParent.getParent;
             subjectParent=subjectParent.getParent;
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
             number=str2num(nodeName(21:end));
             data=allepochs_src{subjIndex,number};
             f2=figure('Name',['View' nodeName 'for subject ' subjectname],'NumberTitle','off');
            % Plot the signal
           
            plot(data','color','k','linewidth',0.01);
            grid on
            axis tight
            
            ylabel('Averaged Value (uV)');
            xlabel('Number of samples ');
              else
             
              if(strcmp(nodeName,'Reconstructed Preprocessed EEG'))
             subjectParent=node.getParent;
             subjectParent=subjectParent.getParent;       
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
             
             data=alleegs_preprocessed_src{subjIndex};
              f2=figure('Name',['View' nodeName 'for subject ' subjectname],'NumberTitle','off');
            % Plot the signal
           
            plot(data','color','k','linewidth',0.01);
            grid on
            axis tight
            
            ylabel('Averaged Value (uV)');
            xlabel('Number of samples ');
              else
             
             if(strcmp(nodeName(1:32),'Reconstructed Preprocessed Epoch'))
             subjectParent=node.getParent;
             subjectParent=subjectParent.getParent; 
             subjectParent=subjectParent.getParent;  
             subjectParent=subjectParent.getParent;  
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
             number=str2num(nodeName(34:end));
             data=allepochs_preprocessed_src{subjIndex,number};
              f2=figure('Name',['View' nodeName 'for subject ' subjectname],'NumberTitle','off');
            % Plot the signal
           
            plot(data','color','k','linewidth',0.01);
            grid on
            axis tight
            
            ylabel('Averaged Value (uV)');
            xlabel('Number of samples ');
             end
              end
              end
        end
        end
         end
         end
         end

function Plot_matrix(hObject, eventData,node)
global allsubjects;       
global alleegs;
global alleegs_src_conn;
global allepochs_src_conn;
global alleegs_preprocessed_src_conn;
global allepochs_preprocessed_src_conn;
global allnoise;
global alleegs_preprocessed;
global allepochs;
global allepochs_preprocessed;
global alleegs_src;
global allepochs_src;
global alleegs_preprocessed_src;
global allepochs_preprocessed_src;
global alleegs_src_conn;
global allepochs_src_conn;
global alleegs_preprocessed_src_conn;
global allepochs_preprocessed_src_conn;

node_in=node;
       if(strcmp(char(node.getName),'Noise covariance matrix'))
           subjectParent=node.getParent;
         subjectname=char(subjectParent.getName);
         subjectname=subjectname(3:end);
        % %          index of the subject to show its eeg in the figure
         subjIndex=find(strcmp(allsubjects.names, subjectname));

            matt=allnoise{subjIndex};
            figure;
            imagesc(matt);
            colorbar
            grid on
            axis tight
            ylabel('ROIs','FontSize', 12);
            xlabel('ROIs','FontSize', 12);

       else
       
band = char(node.getName);
% % Theta, beta,... etc

% % parent=static or dynamic
subjectParent=node.getParent;
staticordynamic=char(subjectParent.getName);
% % parent= reconstructed signal
subjectParent=subjectParent.getParent;
subjectParent=subjectParent.getParent;

nodeName=char(subjectParent.getName);
node=subjectParent;
if(strcmp(nodeName,'Reconstructed EEG'))
 subjectParent=node.getParent;
 subjectname=char(subjectParent.getName);
 subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
 subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
 data=alleegs_src_conn{subjIndex};  
else
if(strcmp(nodeName(1:19),'Reconstructed Epoch'))
 subjectParent=node.getParent;
 subjectParent=subjectParent.getParent;
 subjectParent=subjectParent.getParent;
 subjectname=char(subjectParent.getName);
 subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
 subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
 number=str2num(nodeName(21:end));
 data=allepochs_src_conn{subjIndex,number};    
else
          if(strcmp(nodeName,'Reconstructed Preprocessed EEG'))
     subjectParent=node.getParent;
     subjectParent=subjectParent.getParent;       
     subjectname=char(subjectParent.getName);
     subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
     subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};

     data=alleegs_preprocessed_src_conn{subjIndex};
          else
       if(strcmp(nodeName(1:32),'Reconstructed Preprocessed Epoch'))
         subjectParent=node.getParent;
         subjectParent=subjectParent.getParent; 
         subjectParent=subjectParent.getParent;  
         subjectParent=subjectParent.getParent;  
         subjectname=char(subjectParent.getName);
         subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
         subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
         number=str2num(nodeName(34:end));
         data=allepochs_preprocessed_src_conn{subjIndex,number};
       end
          end
              
end
end
 
 if(strcmp(staticordynamic,'Static'))
 data=data.conn.static;
 switch (band)
     case 'Alpha'
         mat=data.alpha;
     case 'Theta'
        mat=data.theta;
     case 'Gamma'
        mat=data.gamma;
     case 'Beta'
        mat=data.beta;
     case 'Delta'
        mat=data.delta;
      case 'Broadband'
        mat=data.bb;
        case 'Custom'
        mat=data.custom;
 end
f2=figure('Name',['View matrix']);
% Plot the signal

imagesc(mat);
% axes(fig1) %select the current axes, the h holds the han
colorbar

grid on
axis tight

ylabel('ROIs','FontSize', 12);
xlabel('ROIs','FontSize', 12);
% Set where ticks will be
xticks(1:size(mat,1));
yticks(1:size(mat,1));
if(size(mat,2)==68)
load(eeglink_data_path('visualization/desikan/desikan_labels.mat'))
load(eeglink_data_path('visualization/desikan/lobe_colors.mat'))

else
    if(size(mat,2)==148)
        load(eeglink_data_path('visualization/destrieux/destrieux_labels.mat'))
        load(eeglink_data_path('visualization/destrieux/lobe_colors.mat'))

    else
                load(eeglink_data_path('visualization/brainnetome/brainnetome_labels.mat'))
                        load(eeglink_data_path('visualization/brainnetome/lobe_colors.mat'))

    end
end
 

ticklabels = get(gca,'XTickLabel');
% prepend a color for each tick label
for i = 1:length(ticklabels)
    ticklabels_new{i} = ['\color{' colors{i} '}' scout_labels{i}];
end
yticklabels(scout_labels)
set(gca, 'XTickLabel', ticklabels_new);
set(gca, 'YTickLabel', ticklabels_new);


xtickangle(90)
set(gca,'FontSize',7)


 else
  data=data.conn.dynamic;
  switch (band)
     case 'Alpha'
         mat=data.alpha;
     case 'Theta'
        mat=data.theta;
     case 'Gamma'
        mat=data.gamma;
     case 'Beta'
        mat=data.beta;
     case 'Delta'
        mat=data.delta;
      case 'Broadband'
        mat=data.bb;
        case 'Custom'
        mat=data.custom;
  end
  
                  numberWindows=size(mat,1);
                
% %                 find initial time
                node=node_in;

                 dynorstat=node.getParent;
                 connecti=dynorstat.getParent;   
                 initialEpoch=connecti.getParent;       

                 rec_epoch_name=char(initialEpoch.getName);
                 nodeName=rec_epoch_name;
                 node=initialEpoch;
                 
                 if(strcmp(nodeName,'Reconstructed EEG'))
                     subjectParent=node.getParent;
                     subjectname=char(subjectParent.getName);
                     subjectname=subjectname(3:end);
                    % %          index of the subject to show its eeg in the figure
                     subjIndex=find(strcmp(allsubjects.names, subjectname));
                    %              pathfile= allsubjects.paths{subjIndex};
                     sigsrc=alleegs_src{subjIndex}; 
else

                 if(strcmp(nodeName(1:19),'Reconstructed Epoch'))
                 subjectParent=node.getParent;
                 subjectParent=subjectParent.getParent;
                 subjectParent=subjectParent.getParent;
                 subjectname=char(subjectParent.getName);
                 subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                 subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};
                 number=str2num(nodeName(21:end));
                 sigsrc=allepochs_src{subjIndex,number};  
                 
                else
                          if(strcmp(nodeName,'Reconstructed Preprocessed EEG'))
                     subjectParent=node.getParent;
                     subjectParent=subjectParent.getParent;       
                     subjectname=char(subjectParent.getName);
                     subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                     subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};

                     sigsrc=alleegs_preprocessed_src{subjIndex};
                          else
                       if(strcmp(nodeName(1:32),'Reconstructed Preprocessed Epoch'))
                         subjectParent=node.getParent;
                         subjectParent=subjectParent.getParent; 
                         subjectParent=subjectParent.getParent;  
                         subjectParent=subjectParent.getParent;  
                         subjectname=char(subjectParent.getName);
                         subjectname=subjectname(3:end);
                % %          index of the subject to show its eeg in the figure
                         subjIndex=find(strcmp(allsubjects.names, subjectname));
                %              pathfile= allsubjects.paths{subjIndex};
                         number=str2num(nodeName(34:end));
                         sigsrc=allepochs_preprocessed_src{subjIndex,number};
                       end
                          end
                 end
                          

                 end
              srate=alleegs{subjIndex}.srate;

                numberInitWindows=size(sigsrc,2);
                All_time=numberInitWindows/srate;
                stepWindow= (All_time/numberWindows);
                

  
 dynamic_view(mat,stepWindow);
 end
       end

function Plot_network(hObject, eventData,node)
global allsubjects;       
global alleegs;
global alleegs_src_conn;
global allepochs_src_conn;
global alleegs_preprocessed_src_conn;
global allepochs_preprocessed_src_conn;

band = char(node.getName);
% % Theta, beta,... etc

% % parent=static or dynamic
subjectParent=node.getParent;
staticordynamic=char(subjectParent.getName);
% % parent= reconstructed signal
subjectParent=subjectParent.getParent;
subjectParent=subjectParent.getParent;

nodeName=char(subjectParent.getName);
node=subjectParent;
if(strcmp(nodeName,'Reconstructed EEG'))
 subjectParent=node.getParent;
 subjectname=char(subjectParent.getName);
 subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
 subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
 data=alleegs_src_conn{subjIndex};  
else
if(strcmp(nodeName(1:19),'Reconstructed Epoch'))
 subjectParent=node.getParent;
 subjectParent=subjectParent.getParent;
 subjectParent=subjectParent.getParent;
 subjectname=char(subjectParent.getName);
 subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
 subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
 number=str2num(nodeName(21:end));
 data=allepochs_src_conn{subjIndex,number};    
else
          if(strcmp(nodeName,'Reconstructed Preprocessed EEG'))
     subjectParent=node.getParent;
     subjectParent=subjectParent.getParent;       
     subjectname=char(subjectParent.getName);
     subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
     subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};

     data=alleegs_preprocessed_src_conn{subjIndex};
          else
       if(strcmp(nodeName(1:32),'Reconstructed Preprocessed Epoch'))
         subjectParent=node.getParent;
         subjectParent=subjectParent.getParent; 
         subjectParent=subjectParent.getParent;  
         subjectParent=subjectParent.getParent;  
         subjectname=char(subjectParent.getName);
         subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
         subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
         number=str2num(nodeName(34:end));
         data=allepochs_preprocessed_src_conn{subjIndex,number};
       end
          end
              
end
end
 
 if(strcmp(staticordynamic,'Static'))
 data=data.conn.static;

 else
  data=data.conn.dynamic;
 end
  switch (band)
     case 'Alpha'
         mat=data.alpha;
     case 'Theta'
        mat=data.theta;
     case 'Gamma'
        mat=data.gamma;
     case 'Beta'
        mat=data.beta;
     case 'Delta'
        mat=data.delta;
      case 'Broadband'
        mat=data.bb;
        case 'Custom'
        mat=data.custom;
  end
  visualize_network(mat);

function Plot_graph(hObject, eventData,node)
global allsubjects;       
global alleegs;
global alleegs_src_conn;
global allepochs_src_conn;
global alleegs_preprocessed_src_conn;
global allepochs_preprocessed_src_conn;

band = char(node.getName);
% % Theta, beta,... etc

% % parent=static or dynamic
subjectParent=node.getParent;
staticordynamic=char(subjectParent.getName);
% % parent= reconstructed signal
subjectParent=subjectParent.getParent;
subjectParent=subjectParent.getParent;

nodeName=char(subjectParent.getName);
node=subjectParent;
if(strcmp(nodeName,'Reconstructed EEG'))
 subjectParent=node.getParent;
 subjectname=char(subjectParent.getName);
 subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
 subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
 data=alleegs_src_conn{subjIndex};  
else
if(strcmp(nodeName(1:19),'Reconstructed Epoch'))
 subjectParent=node.getParent;
 subjectParent=subjectParent.getParent;
 subjectParent=subjectParent.getParent;
 subjectname=char(subjectParent.getName);
 subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
 subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
 number=str2num(nodeName(21:end));
 data=allepochs_src_conn{subjIndex,number};    
else
          if(strcmp(nodeName,'Reconstructed Preprocessed EEG'))
     subjectParent=node.getParent;
     subjectParent=subjectParent.getParent;       
     subjectname=char(subjectParent.getName);
     subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
     subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};

     data=alleegs_preprocessed_src_conn{subjIndex};
          else
       if(strcmp(nodeName(1:32),'Reconstructed Preprocessed Epoch'))
         subjectParent=node.getParent;
         subjectParent=subjectParent.getParent; 
         subjectParent=subjectParent.getParent;  
         subjectParent=subjectParent.getParent;  
         subjectname=char(subjectParent.getName);
         subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
         subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
         number=str2num(nodeName(34:end));
         data=allepochs_preprocessed_src_conn{subjIndex,number};
       end
          end
              
end
end
 
 if(strcmp(staticordynamic,'Static'))
 data=data.conn.static;

 else
  data=data.conn.dynamic;
 end
  switch (band)
     case 'Alpha'
         mat=data.alpha;
     case 'Theta'
        mat=data.theta;
     case 'Gamma'
        mat=data.gamma;
     case 'Beta'
        mat=data.beta;
     case 'Delta'
        mat=data.delta;
      case 'Broadband'
        mat=data.bb;
        case 'Custom'
        mat=data.custom;
  end
  visualize_graph(mat);


function Compute_connectivity(hObject, eventData,node)
    global alleegs;
global alleegs_src;
global allepochs_src;
global alleegs_preprocessed_src;
global allepochs_preprocessed_src;
global allsubjects;

nodeName = char(node.getName);
        
if(strcmp(nodeName,'Reconstructed EEG'))
 subjectParent=node.getParent;
 subjectname=char(subjectParent.getName);
 subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
 subjIndex=find(strcmp(allsubjects.names, subjectname));
 EEG=alleegs{subjIndex};
%              pathfile= allsubjects.paths{subjIndex};
 data=alleegs_src{subjIndex};
 srate=EEG.srate;
 EEG={};
 EEG{1}=data;
Form_connectivity(EEG,srate,node,0);

 else

  if(strcmp(nodeName(1:19),'Reconstructed Epoch'))
 subjectParent=node.getParent;
 subjectParent=subjectParent.getParent;
 subjectParent=subjectParent.getParent;
 subjectname=char(subjectParent.getName);
 subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
 subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
 number=str2num(nodeName(21:end));
 data=allepochs_src{subjIndex,number};
 
  EEG=alleegs{subjIndex};
%              pathfile= allsubjects.paths{subjIndex};
 srate=EEG.srate;
  EEG={};
 EEG{1}=data;
Form_connectivity(EEG,srate,node,0);

              else
             
              if(strcmp(nodeName,'Reconstructed Preprocessed EEG'))
             subjectParent=node.getParent;
             subjectParent=subjectParent.getParent;       
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
             
             data=alleegs_preprocessed_src{subjIndex};
  EEG=alleegs{subjIndex};
%              pathfile= allsubjects.paths{subjIndex};
 srate=EEG.srate;
  EEG={};
 EEG{1}=data;
Form_connectivity(EEG,srate,node,0);

              else
             
             if(strcmp(nodeName(1:32),'Reconstructed Preprocessed Epoch'))
             subjectParent=node.getParent;
             subjectParent=subjectParent.getParent; 
             subjectParent=subjectParent.getParent;  
             subjectParent=subjectParent.getParent;  
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
             number=str2num(nodeName(34:end));
             data=allepochs_preprocessed_src{subjIndex,number};
  EEG=alleegs{subjIndex};
%              pathfile= allsubjects.paths{subjIndex};
 srate=EEG.srate;
 EEG={};
 EEG{1}=data;
Form_connectivity(EEG,srate,node,0);

            
       
         end
              end
  end
end
             
function NoiseCovariance_calculation(hObject, eventData,node)
     global allsubjects;       
     global alleegs;
     global alleegs_preprocessed;
     global allepochs;
     global allepochs_preprocessed;
     
         nodeName = char(node.getName);
         if(strcmp(nodeName,'EEG'))
% %              Plot EEG in a new window
             subjectParent=node.getParent;
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %              index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
              EEG=alleegs{subjIndex};
            numberSamples=size(EEG.data,2);
            numberElectrodes=size(EEG.data,1);
%             WriteInfo(eegS,pathfile,subjectname,info_panel)
         else
         
         if(strcmp(nodeName,'EEG_preprocessed'))
% %              Plot EEG in a new window
             subjectParent=node.getParent;
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %              index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
             pathfile= allsubjects.paths{subjIndex};
              EEG=alleegs_preprocessed{subjIndex};
 
            numberSamples=size(EEG.data,2);
            numberElectrodes=size(EEG.data,1);
           

%             WriteInfo(eegS,pathfile,subjectname,info_panel)

         else
        if(startsWith(nodeName,'Epoch_'))
             [EEG,subjIndex,subjectname,~,~]=eeglink_resolve_eeg_node(node); %#ok<ASGLU>
             subjectParent=node.getParent;
             numberSamples=size(EEG.data,2); %#ok<NASGU>
        else 
        
        if(startsWith(nodeName,'Preprocessed Epoch_'))
             subjectParent=node.getParent;
             subjectParent=subjectParent.getParent;
             subjectParent=subjectParent.getParent;
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
             number=str2double(nodeName(20:end));
             EEG=allepochs_preprocessed{subjIndex,number};
            
            numberSamples=size(EEG.data,2);
            
        end
        end
         end
         end
    Form_calculateNoiseCov(EEG,subjIndex,subjectParent);         

function Reconstruct_sources(hObject, eventData,node)
     global allsubjects;  
     global alleegs;
     global allepochs;
     global alleegs_preprocessed;
     global allepochs_preprocessed;
     nodeName = char(node.getName);
     if strcmp(nodeName,'EEG') || strcmp(nodeName,'EEG_preprocessed') || startsWith(nodeName,'Epoch_') || startsWith(nodeName,'Preprocessed Epoch_')
         try
             [EEG,subjIndex,~,~,~]=eeglink_resolve_eeg_node(node);
             Form_inverseMethod(EEG,node,subjIndex);
             return;
         catch ME
             errordlg(ME.message,'EEGLINK - Source reconstruction');
             return;
         end
     end
     if(strcmp(nodeName,'EEG'))
% %              Plot EEG in a new window
             subjectParent=node.getParent;
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %              index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
              EEG=alleegs{subjIndex};
              
            
            numberSamples=size(EEG.data,2);
            numberElectrodes=size(EEG.data,1);
            

%             WriteInfo(eegS,pathfile,subjectname,info_panel)

         else
         
         if(strcmp(nodeName,'EEG_preprocessed'))
% %              Plot EEG in a new window
             subjectParent=node.getParent;
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %              index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
              EEG=alleegs_preprocessed{subjIndex};
 
            numberSamples=size(EEG.data,2);
            numberElectrodes=size(EEG.data,1);
           

%             WriteInfo(eegS,pathfile,subjectname,info_panel)

         else
        if(startsWith(nodeName,'Epoch_'))
% %              Plot EEG in a new window
             subjectParent=node.getParent;
            subjectParent=subjectParent.getParent;
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %              index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
             number=str2double(nodeName(7:end));
              EEG=allepochs{subjIndex,number};   
            
            numberSamples=size(EEG.data,2);
            
            
           

%             WriteInfo(eegS,pathfile,subjectname,info_panel)

        else 
        
        if(startsWith(nodeName,'Preprocessed Epoch_'))
             subjectParent=node.getParent;
             subjectParent=subjectParent.getParent;
             subjectParent=subjectParent.getParent;
             subjectname=char(subjectParent.getName);
             subjectname=subjectname(3:end);
% %          index of the subject to show its eeg in the figure
             subjIndex=find(strcmp(allsubjects.names, subjectname));
%              pathfile= allsubjects.paths{subjIndex};
             number=str2double(nodeName(20:end));
             EEG=allepochs_preprocessed{subjIndex,number};
            
            numberSamples=size(EEG.data,2);
            
        end
        end
         end
     end
    
    % %  get eegS as EEGLAB STRUCT
    
    Form_inverseMethod(EEG,node,subjIndex);  
        
  function PreProcess_EEG(~,~,node)
% Modern EEGLINK preprocessing: EEGLAB + ICLabel, no Automagic.
global tree;
try
    if nargin < 3 || isempty(node)
        errordlg('Please select a subject or EEG node first.','EEGLINK');
        return;
    end
    eeglink_preprocess_form(node, tree);
catch ME
    errordlg(sprintf('Could not open preprocessing:\n%s',ME.message),'EEGLINK');
end

function PreProcess_segment(hObject, eventData,node)
     global allsubjects;  
     global allepochs;
     nodeName = char(node.getName);
     
     subjectParent=node.getParent;
     subjectParent=subjectParent.getParent;
     subjectname=char(subjectParent.getName);
     subjectname=subjectname(3:end);
% %              index of the subject to show its eeg in the figure
     subjIndex=find(strcmp(allsubjects.names, subjectname));
    % %  get eegS as EEGLAB STRUCT
    
    EEG=allepochs{subjIndex,str2double(nodeName(7:end))};
%     remove cmnts
% %     if(strcmp(EEG.setname, subjectname))
% % To ensure that it is the same subject in the eeglab structure
% 1: set Default parameters for autpomagic, 2: run Automagic and get user parameters, 3: preprocess            
    [params, Visparams, CVG]=tryDefaults();

    settingsGUI(params, Visparams, CVG,EEG,node,subjIndex);        

function Segment_EEG(hObject, eventData,node)
     global allsubjects;
     global alleegs;
     global alleegs_preprocessed;

     nodeName = char(node.getName);
     subjectParent = node.getParent;
     subjectname = char(subjectParent.getName);
     subjectname = subjectname(3:end);
     subjIndex = find(strcmp(allsubjects.names, subjectname),1);

     if isempty(subjIndex)
         errordlg('Could not identify the selected subject.','EEGLINK');
         return;
     end

     if strcmp(nodeName,'EEG_preprocessed')
         if numel(alleegs_preprocessed)<subjIndex || isempty(alleegs_preprocessed{subjIndex})
             errordlg('No preprocessed EEG is available for this subject.','EEGLINK');
             return;
         end
         EEG = alleegs_preprocessed{subjIndex};
     else
         if numel(alleegs)<subjIndex || isempty(alleegs{subjIndex})
             errordlg('No EEG is available for this subject.','EEGLINK');
             return;
         end
         EEG = alleegs{subjIndex};
     end

     Form_segment(EEG,node,subjIndex);

function Import_EEG(hObject, eventData,node,jmenu)
% % SHould open a form to import EEG then create a node in the tree named
% EEG

global tree;
global treeModel;
global fig1;
global plotting_panel;
global fpath;
global info_panel;
global subjname;
global allsubjects;
global numberSubjects;
global alleegs; 

% % Import EEG
try
if(strcmp(node.getFirstChild.getName,'EEG'))
% %     There is a previous EEG so we tell the user that the previous EEG
% will be replaced by the new one
   myicon = imread('Icons/logo_new_eegnet.png');
   msgfig=msgbox('You have already imported EEGs. The previous signals will be replaced by the new ones','Warning','custom',myicon);     
   uiwait(msgfig);
end
end
% % % % [filename,pathname]=uigetfile({'*.mat','Import EEG Signal File (*.mat)'});
% % % % if isequal(filename,0)||isequal(pathname,0)
% % % %     return
% % % % else
% % % %     fpath=fullfile(pathname,filename);
% % % % end
% % % %  cellOut=struct2cell(load(fpath));
% % % %  eegS=(cellOut{1}); 
% % % %  
% % % % nodeName = char(node.getName);
% % % % subjectname=nodeName;
% % % % subjectname=subjectname(3:end);
% % % % % %              index of the subject to show its eeg in the figure
% % % % subjIndex=find(strcmp(allsubjects.names, subjectname));
% % % % allsubjects.paths{subjIndex}=fpath;
% % % % 
% % % % ViewSignal(eegS,fig1,plotting_panel);
% % % % WriteInfo(eegS,fpath,subjname,info_panel);
% % % % EEG=writeEEGLAB_struct(eegS,128,subjectname,filename,pathname,'data/standard-10-5-cap385.elp');
% % % % 
% % % % 
% % % % if(node.getChildCount==0)
% % % % % % Add EEG in tree
% % % % parent = node;
% % % % childNode = eeglink_legacy_treenode('dummy', 'EEG', [], 0);
% % % % [I] = imread('Icons/javaImage_eeg.png');
% % % % javaImage_eeg = im2java(I);
% % % % 
% % % % childNode.setIcon(javaImage_eeg);
% % % % treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
% % % % % expand to show added child
% % % % tree.setSelectedNode( childNode );
% % % % % insure additional nodes are added to parent
% % % % tree.setSelectedNode( parent );
% % % % % end
Form_loadfiles(node);

function Preprocess_manysubjects(hObject, eventData,node,jmenu)

preprocess_many_subjects(node);

function Reconstruct_manysubjects(hObject, eventData,node,jmenu)

Form_reconstruct_many_subjects(node);

function Connectivity_manysubjects(hObject, eventData,node,jmenu)

Form_conn_many_subjects(node);

function Preprocess_segments(hObject, eventData,node,jmenu)
% % SHould open a form to import EEG then create a node in the tree named
% EEG
global allsubjects;
nodeName = char(node.getName);
subjectname=nodeName;
subjectname=subjectname(3:end);
subjIndex=find(strcmp(allsubjects.names, subjectname));
Form_preprocessSegments(subjIndex,node)

function Reconstruct_segments(hObject, eventData,node,jmenu)
% % SHould open a form to import EEG then create a node in the tree named
% EEG
global allsubjects;
nodeName = char(node.getName);
subjectname=nodeName;
subjectname=subjectname(3:end);
subjIndex=find(strcmp(allsubjects.names, subjectname));
Form_recSrcSegments(subjIndex,node)

function Connectivity_segments(hObject, eventData,node,jmenu)
% % SHould open a form to import EEG then create a node in the tree named
% EEG
global allsubjects;
nodeName = char(node.getName);
subjectname=nodeName;
subjectname=subjectname(3:end);
subjIndex=find(strcmp(allsubjects.names, subjectname));
Form_connectivityAll(subjIndex,node)


function Delete_subject(hObject, eventData,node)

global treeModel;
global allsubjects;  
global alleegs;
global alleegs_preprocessed;
global allepochs;
global plotting_panel;
global info_panel;
global alleegs_preprocessed_interp;
global allepochs_preprocessed;
global allepochs_preprocessed_interp;
global allmodels;
global allnoise;
global alleegs_src;
global allepochs_src;
global alleegs_preprocessed_src;
global allepochs_preprocessed_src;
global alleegs_src_conn;
global allepochs_src_conn;
global alleegs_preprocessed_src_conn;
global allepochs_preprocessed_src_conn;

% childNode.setIcon(javaImage_subj);
treeModel.removeNodeFromParent( node );
% % We should remove the subject from the array
nodeName = char(node.getName);
subjectname=nodeName;
subjectname=subjectname(3:end);
subjIndex=find(strcmp(allsubjects.names, subjectname));
allsubjects.names{subjIndex}='';
allsubjects.paths{subjIndex}='';
alleegs{subjIndex}=struct();
alleegs_preprocessed{subjIndex}=struct();
alleegs_preprocessed_interp{subjIndex}=[];
alleegs_src{subjIndex}=[];
allmodels{subjIndex}=[];
allnoise{subjIndex}=[];
alleegs_preprocessed_src{subjIndex}=[];
alleegs_preprocessed_src_conn{subjIndex}=struct();
alleegs_src_conn{subjIndex}=struct();

for i=1:size(allepochs,2)
allepochs{subjIndex,i}=struct();
end
for i=1:size(allepochs_preprocessed,2)
allepochs_preprocessed{subjIndex,i}=struct();
allepochs_preprocessed_interp{subjIndex,i}=[];
end
for i=1:size(allepochs_src,2)
allepochs_src{subjIndex,i}=[];
end

for i=1:size(allepochs_preprocessed_src,2)
allepochs_preprocessed_src{subjIndex,i}=[];
end

for i=1:size(allepochs_src_conn,2)
allepochs_src_conn{subjIndex,i}=struct();
end


for i=1:size(allepochs_preprocessed_src_conn,2)
allepochs_preprocessed_src_conn{subjIndex,i}=struct();
end

set(plotting_panel,'Visible','off');
set(info_panel,'Visible','off');


function Delete_segment(hObject, eventData,node)
global plotting_panel;
global info_panel;
global treeModel;
global allsubjects;  
global allepochs;
global allepochs_src;
global allepochs_src_conn;
global allepochs_preprocessed;
global allepochs_preprocessed_interp;
global allepochs_preprocessed_src;
global allepochs_preprocessed_src_conn;
% childNode.setIcon(javaImage_subj);
 nodeName = char(node.getName);
 subjectParent=node.getParent;
 subjectParent=subjectParent.getParent;
 subjectname=char(subjectParent.getName);
 subjectname=subjectname(3:end);
% %              index of the subject to delete its eeg path
 subjIndex=find(strcmp(allsubjects.names, subjectname));
 i=str2double(nodeName(7:end));
allepochs{subjIndex,str2double(nodeName(7:end))}=struct();
allepochs_src{subjIndex,str2double(nodeName(7:end))}=[];
allepochs_src_conn{subjIndex,str2double(nodeName(7:end))}=struct();
allepochs_preprocessed{subjIndex,i}=struct();
allepochs_preprocessed_interp{subjIndex,i}=[];
allepochs_preprocessed_src{subjIndex,str2double(nodeName(7:end))}=[];
allepochs_preprocessed_src_conn{subjIndex,str2double(nodeName(7:end))}=struct();

treeModel.removeNodeFromParent( node );

set(plotting_panel,'Visible','off');
set(info_panel,'Visible','off');

function Delete_pre_segment(hObject, eventData,node)
global plotting_panel;
global info_panel;
global treeModel;
global allsubjects;  
global allepochs_preprocessed;
global allepochs_preprocessed_interp;
global allepochs_preprocessed_src;
global allepochs_preprocessed_src_conn;

% childNode.setIcon(javaImage_subj);
 nodeName = char(node.getName);
 subjectParent=node.getParent;
 subjectParent=subjectParent.getParent;
  subjectParent=subjectParent.getParent;
 subjectname=char(subjectParent.getName);
 subjectname=subjectname(3:end);
% %              index of the subject to delete its eeg path
 subjIndex=find(strcmp(allsubjects.names, subjectname));
 i=nodeName(19:end);
allepochs_preprocessed{subjIndex,str2double(nodeName(19:end))}=struct();
allepochs_preprocessed_interp{subjIndex,i}=[];
allepochs_preprocessed_src{subjIndex,i}=[];
allepochs_preprocessed_src_conn{subjIndex,i}=struct();


treeModel.removeNodeFromParent( node );

set(plotting_panel,'Visible','off');
set(info_panel,'Visible','off');

function Delete_EEG(hObject, eventData,node)
global plotting_panel;
global info_panel;
global treeModel;
global allsubjects; 
global allepochs;
global alleegs_preprocessed;
global alleegs;
global alleegs_preprocessed_interp;
global alleegs_src;
global allepochs_src;
global alleegs_preprocessed_src;
global alleegs_src_conn;
global allepochs_src_conn;
global alleegs_preprocessed_src_conn;
global allepochs_preprocessed;
global allepochs_preprocessed_interp;
global allepochs_preprocessed_src;
global allepochs_preprocessed_src_conn;

% childNode.setIcon(javaImage_subj);
% % We should remove the EEG path from the array
 nodeName = char(node.getName);
 subjectParent=node.getParent;
 subjectname=char(subjectParent.getName);
 subjectname=subjectname(3:end);
% %              index of the subject to delete its eeg path
 subjIndex=find(strcmp(allsubjects.names, subjectname));
allsubjects.paths{subjIndex}='';
if(strcmp(nodeName,'EEG_preprocessed'))
    alleegs_preprocessed{subjIndex}=struct();
    alleegs_preprocessed_interp{subjIndex}=[];
    alleegs_preprocessed_src{subjIndex}=[];
    alleegs_preprocessed_src_conn{subjIndex}=struct();
else
     if(strcmp(nodeName,'EEG'))
         alleegs{subjIndex}=struct();
         alleegs_src{subjIndex}=[];
         alleegs_src_conn{subjIndex}=struct();

        for i=1:size(allepochs,2)
        allepochs{subjIndex,i}=struct();
        end
        for i=1:size(allepochs_src,2)
        allepochs_src{subjIndex,i}=[];
        end
         for i=1:size(allepochs_src_conn,2)
        allepochs_src_conn{subjIndex,i}=struct();
         end
        for i=1:size(allepochs_preprocessed_src,2)
        allepochs_preprocessed_src{subjIndex,i}=[];
        end
        for i=1:size(allepochs_preprocessed,2)
        allepochs_preprocessed{subjIndex,i}=struct();
        allepochs_preprocessed_interp{subjIndex,i}=[];
        end
        for i=1:size(allepochs_preprocessed_src_conn,2)
        allepochs_preprocessed_src_conn{subjIndex,i}=struct();
        end


     end
end
treeModel.removeNodeFromParent( node );
set(plotting_panel,'Visible','off');
set(info_panel,'Visible','off');


% --- Outputs from this function are returned to the command line.
function varargout = eegnet_main_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --------------------------------------------------------------------
function file_mb_Callback(hObject, eventdata, handles)
% hObject    handle to file_mb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --------------------------------------------------------------------
function study_mb_Callback(hObject, eventdata, handles)
% hObject    handle to study_mb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --------------------------------------------------------------------
function help_mb_Callback(hObject, eventdata, handles)
% hObject    handle to help_mb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --------------------------------------------------------------------
function ss_mb_Callback(hObject, eventdata, handles)
% hObject    handle to ss_mb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --------------------------------------------------------------------
function GA_mb_Callback(hObject, eventdata, handles)
% hObject    handle to ss_mb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
Form_GroupAnalysis

% --------------------------------------------------------------------
function new_mb_Callback(hObject, eventdata, handles)
% hObject    handle to new_mb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    Form_New();


% --------------------------------------------------------------------
function open_mb_Callback(hObject, eventdata, handles)
% hObject    handle to open_mb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
[filename,pathname]=uigetfile({'*.mat','Import EEGLink dataset (*.mat)'});
if isequal(filename,0)||isequal(pathname,0)
    return
else
    fpath=fullfile(pathname,filename);
  cellOut=struct2cell(load(fpath));
  f = waitbar(0,'Please wait...');

 EEGNET=(cellOut{1});
end
import javax.swing.*
import javax.swing.tree.*;

global tree;
global treeModel;
global rootNode;
global numberSubjects;
global allsubjects;
global alleegs; 
global alleegs_preprocessed;
global alleegs_preprocessed_interp;
global allepochs;
global allepochs_preprocessed;
global allepochs_preprocessed_interp;
global allmodels;
global allnoise;
global alleegs_src;
global allepochs_src;
global alleegs_preprocessed_src;
global allepochs_preprocessed_src;
global alleegs_src_conn;
global allepochs_src_conn;
global alleegs_preprocessed_src_conn;
global allepochs_preprocessed_src_conn;

% tree=EEGNET.tree;
% treeModel=EEGNET.treeModel;
% rootNode=EEGNET.rootNode;
numberSubjects=EEGNET.numberSubjects;
allsubjects=EEGNET.allsubjects;
alleegs=EEGNET.alleegs; 
alleegs_preprocessed=EEGNET.alleegs_preprocessed;
alleegs_preprocessed_interp=EEGNET.alleegs_preprocessed_interp;
allepochs=EEGNET.allepochs;
allepochs_preprocessed=EEGNET.allepochs_preprocessed;
allepochs_preprocessed_interp=EEGNET.allepochs_preprocessed_interp;
allmodels=EEGNET.allmodels;
allnoise=EEGNET.allnoise;
alleegs_src=EEGNET.alleegs_src;
allepochs_src=EEGNET.allepochs_src;
alleegs_preprocessed_src=EEGNET.alleegs_preprocessed_src;
allepochs_preprocessed_src=EEGNET.allepochs_preprocessed_src;
alleegs_src_conn=EEGNET.alleegs_src_conn;
allepochs_src_conn=EEGNET.allepochs_src_conn;
alleegs_preprocessed_src_conn=EEGNET.alleegs_preprocessed_src_conn;
allepochs_preprocessed_src_conn=EEGNET.allepochs_preprocessed_src_conn;


[I] = imread('Icons/database_navy1.png');
javaImage_database = im2java(I);
[I] = imread('Icons/subj_navy.png');

% Legacy decorative image removed in R2026a layout.
set(handles.figure1, 'Name', 'EEGLink');

javaImage_subj = im2java(I);
rootNode = eeglink_legacy_treenode('root', 'Database',[], 0);
rootNode.setIcon(javaImage_database);  
% set treeModel
treeModel = EEGLinkTreeModel( rootNode );
%  
% % create the tree
parent_tree=handles.uipanel4;
[tree, container] = eeglink_legacy_uitree( 'Root','Database', 'Parent',parent_tree); % Parent is ignored
set(container, 'Parent',handles.uipanel4);  
% tree.getTree.setBackground(java.awt.Color(0.94,0.94,0.94));
tree.setModel( treeModel );
% some layout
set(tree,'Units', 'normalized', 'position', [0.04 0.0000001 0.92 0.89]);
tree.setSelectedNode(rootNode );
drawnow;
jmenu = javax.swing.JPopupMenu;

jtree = tree.getTree;
set(jtree, 'MousePressedCallback', @mousePressedCallback);
% Prepare the context menu (note the use of HTML labels)
set(jtree, 'MousePressedCallback', {@mousePressedCallback,jmenu});
% Set the mouse-press callback
set(jtree, 'MouseClickedCallback', {@mouseClickedCallback,jmenu});

% % create subjects, in each subject create eeg and preprocessed eeg, in each eeg create rec eeg, epochs
% nodes, in each epoch create preprocessed epochs, in each preprocessed
% epoch 
jmenu = javax.swing.JPopupMenu;

for i=1:numberSubjects
       
% %             create subjects nodes
        parent = rootNode;
        childNode = eeglink_legacy_treenode('dummy', ['S_' allsubjects.names{i}], [], 0);
        childNodeS=childNode;
        childNode.setIcon(javaImage_subj);
        treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
        % expand to show added child
        tree.setSelectedNode( childNode );
        % insure additional nodes are added to parent
        tree.setSelectedNode( parent ); 
        
% %         create eegs
 try
            alleegs{i};
        parent = childNodeS;
        childNode = eeglink_legacy_treenode('dummy', 'EEG', [], 0);
        childNodeE=childNode;
        [I] = imread('Icons/javaImage_eeg.png');
        javaImage_eeg = im2java(I);
        childNode.setIcon(javaImage_eeg);
        treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
        % expand to show added child
        tree.setSelectedNode( childNode );
        % insure additional nodes are added to parent
        tree.setSelectedNode( parent );
        
        try 
            allepochs{i,1}.data;
            for nbepochs=1:size(allepochs,2)
                try
                    allepochs{i,nbepochs}.data;
                            parent = childNodeE;
                            childNode = eeglink_legacy_treenode('dummy', ['Epoch_' num2str(nbepochs)], [], 0);
                            childNodeEpoch=childNode;
                            [I] = imread('Icons/javaImage_eeg.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                    try
                        allepochs_preprocessed{i,nbepochs}.data;
                            parent = childNodeEpoch;
                            childNode = eeglink_legacy_treenode('dummy', ['Preprocessed Epoch_' num2str(nbepochs)], [], 0);
                            childNodePreEpoch=childNode;
                            [I] = imread('Icons/javaImage_eeg.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            
                                if(size(allepochs_preprocessed_src{i,nbepochs},2))
                                     parent = childNodePreEpoch;
                            childNode = eeglink_legacy_treenode('dummy', ['Reconstructed Preprocessed Epoch_' num2str(nbepochs)], [], 0);
                            childNodeRecPreEpoch=childNode;
                            [I] = imread('Icons/javaImage_eeg.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            
                                                        try
                                allepochs_preprocessed_src_conn{i,nbepochs}.conn;
                                 parent = childNodeRecPreEpoch;
                            childNode = eeglink_legacy_treenode('dummy', ['Connectivity'], [], 0);
                            childNodeConnectivity=childNode;
                            [I] = imread('Icons/connectivity_icon.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            
                            try
                                allepochs_preprocessed_src_conn{i,nbepochs}.conn.static;
                                parent = childNodeConnectivity;
                            childNode = eeglink_legacy_treenode('dummy', ['Static'], [], 0);
                            childNodeStat=childNode;
                            [I] = imread('Icons/static_icon.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
% %                             delta
                            try
                                allepochs_preprocessed_src_conn{i,nbepochs}.conn.static.delta;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Delta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
 % %                             theta
                            try
                                allepochs_preprocessed_src_conn{i,nbepochs}.conn.static.theta;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Theta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
   % %                             alpha
                            try
                                allepochs_preprocessed_src_conn{i,nbepochs}.conn.static.alpha;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Alpha'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
% %                             beta
                            try
                                allepochs_preprocessed_src_conn{i,nbepochs}.conn.static.beta;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Beta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
  % %                             Gamma
                            try
                                allepochs_preprocessed_src_conn{i,nbepochs}.conn.static.gamma;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Gamma'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
 % %                             BB
                            try
                                allepochs_preprocessed_src_conn{i,nbepochs}.conn.static.bb;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Broadband'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
   % %                             delta
                            try
                                allepochs_preprocessed_src_conn{i,nbepochs}.conn.static.custom;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Custom'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
                  
                            
                            catch
                            end
                            
                            
                             try
                                allepochs_preprocessed_src_conn{i,nbepochs}.conn.dynamic;
                                parent = childNodeConnectivity;
                            childNode = eeglink_legacy_treenode('dummy', ['Dynamic'], [], 0);
                            childNodeDyn=childNode;
                            [I] = imread('Icons/dynamic_icon.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            
                            % %                             delta
                            try
                                allepochs_preprocessed_src_conn{i,nbepochs}.conn.dynamic.delta;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Delta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
 % %                             theta
                            try
                                allepochs_preprocessed_src_conn{i,nbepochs}.conn.dynamic.theta;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Theta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
   % %                             alpha
                            try
                                allepochs_preprocessed_src_conn{i,nbepochs}.conn.dynamic.alpha;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Alpha'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
% %                             beta
                            try
                                allepochs_preprocessed_src_conn{i,nbepochs}.conn.dynamic.beta;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Beta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
  % %                             Gamma
                            try
                                allepochs_preprocessed_src_conn{i,nbepochs}.conn.dynamic.gamma;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Gamma'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
 % %                             BB
                            try
                                allepochs_preprocessed_src_conn{i,nbepochs}.conn.dynamic.bb;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Broadband'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
   % %                             delta
                            try
                                allepochs_preprocessed_src_conn{i,nbepochs}.conn.dynamic.custom;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Custom'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
                            
                            catch
                            end
                            
                            catch
                            end

                                end
                    catch
                    end
                    
                    try
                        allepochs_src{i,nbepochs};
                        
                        if(size(allepochs_src{i,nbepochs},2>0))
                           parent = childNodeEpoch;
                            childNode = eeglink_legacy_treenode('dummy', ['Reconstructed Epoch_' num2str(nbepochs)], [], 0);
                            childNodeSrcEpoch=childNode;
                            [I] = imread('Icons/javaImage_eeg.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );

                            try
                                allepochs_src_conn{i,nbepochs}.conn;
                                 parent = childNodeSrcEpoch;
                            childNode = eeglink_legacy_treenode('dummy', ['Connectivity'], [], 0);
                            childNodeConnectivity=childNode;
                            [I] = imread('Icons/connectivity_icon.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            
                            try
                                allepochs_src_conn{i,nbepochs}.conn.static;
                                parent = childNodeConnectivity;
                            childNode = eeglink_legacy_treenode('dummy', ['Static'], [], 0);
                            childNodeStat=childNode;
                            [I] = imread('Icons/static_icon.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
% %                             delta
                            try
                                allepochs_src_conn{i,nbepochs}.conn.static.delta;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Delta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
 % %                             theta
                            try
                                allepochs_src_conn{i,nbepochs}.conn.static.theta;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Theta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
   % %                             alpha
                            try
                                allepochs_src_conn{i,nbepochs}.conn.static.alpha;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Alpha'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
% %                             beta
                            try
                                allepochs_src_conn{i,nbepochs}.conn.static.beta;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Beta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
  % %                             Gamma
                            try
                                allepochs_src_conn{i,nbepochs}.conn.static.gamma;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Gamma'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
 % %                             BB
                            try
                                allepochs_src_conn{i,nbepochs}.conn.static.bb;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Broadband'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
   % %                             delta
                            try
                                allepochs_src_conn{i,nbepochs}.conn.static.custom;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Custom'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
                  
                            
                            catch
                            end
                            
                            
                             try
                                allepochs_src_conn{i,nbepochs}.conn.dynamic;
                                parent = childNodeConnectivity;
                            childNode = eeglink_legacy_treenode('dummy', ['Dynamic'], [], 0);
                            childNodeDyn=childNode;
                            [I] = imread('Icons/dynamic_icon.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            
                            % %                             delta
                            try
                                allepochs_src_conn{i,nbepochs}.conn.dynamic.delta;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Delta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
 % %                             theta
                            try
                                allepochs_src_conn{i,nbepochs}.conn.dynamic.theta;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Theta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
   % %                             alpha
                            try
                                allepochs_src_conn{i,nbepochs}.conn.dynamic.alpha;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Alpha'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
% %                             beta
                            try
                                allepochs_src_conn{i,nbepochs}.conn.dynamic.beta;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Beta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
  % %                             Gamma
                            try
                                allepochs_src_conn{i,nbepochs}.conn.dynamic.gamma;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Gamma'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
 % %                             BB
                            try
                                allepochs_src_conn{i,nbepochs}.conn.dynamic.bb;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Broadband'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
   % %                             delta
                            try
                                allepochs_src_conn{i,nbepochs}.conn.dynamic.custom;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Custom'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
                            
                            catch
                            end
                            
                            catch
                            end
                        end
                    catch
                    end
                catch
                end
            end
        catch
        end
 catch
 end
 
 try
        alleegs_preprocessed{i};
        parent = childNodeS;
        childNode = eeglink_legacy_treenode('dummy', 'EEG_preprocessed', [], 0);
        childNodepre=childNode;
        [I] = imread('Icons/javaImage_eeg.png');
        javaImage_eeg = im2java(I);
        childNode.setIcon(javaImage_eeg);
        treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
        % expand to show added child
        tree.setSelectedNode( childNode );
        % insure additional nodes are added to parent
        tree.setSelectedNode( parent );
        
        try
        alleegs_preprocessed_src{i};
        parent = childNodepre;
        childNode = eeglink_legacy_treenode('dummy', 'Reconstructed Preprocessed EEG', [], 0);
        childRecPre=childNode;
        
        [I] = imread('Icons/javaImage_eeg.png');
        javaImage_eeg = im2java(I);
        childNode.setIcon(javaImage_eeg);
        treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
        % expand to show added child
        tree.setSelectedNode( childNode );
        % insure additional nodes are added to parent
        tree.setSelectedNode(parent);
        
        try
                                alleegs_preprocessed_src_conn{i}.conn;
                                 parent = childRecPre;
                            childNode = eeglink_legacy_treenode('dummy', ['Connectivity'], [], 0);
                            childNodeConnectivity=childNode;
                            [I] = imread('Icons/connectivity_icon.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            
                            try
                                
                                alleegs_preprocessed_src_conn{i}.conn.static;
                                parent = childNodeConnectivity;
                            childNode = eeglink_legacy_treenode('dummy', ['Static'], [], 0);
                            childNodeStat=childNode;
                            [I] = imread('Icons/static_icon.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
% %                             delta
                            try
                                alleegs_preprocessed_src_conn{i}.conn.delta;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Delta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
 % %                             theta
                            try
                                alleegs_preprocessed_src_conn{i}.conn.static.theta;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Theta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
   % %                             alpha
                            try
                                alleegs_preprocessed_src_conn{i}.conn.static.alpha;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Alpha'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
% %                             beta
                            try
                                alleegs_preprocessed_src_conn{i}.conn.static.beta;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Beta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
  % %                             Gamma
                            try
                                alleegs_preprocessed_src_conn{i}.conn.static.gamma;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Gamma'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
 % %                             BB
                            try
                                alleegs_preprocessed_src_conn{i}.conn.static.bb;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Broadband'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
   % %                             delta
                            try
                                alleegs_preprocessed_src_conn{i}.conn.static.custom;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Custom'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
                  
                            
                            catch
                            end
                            
                            
                             try
                                alleegs_preprocessed_src_conn{i}.conn.dynamic;
                                parent = childNodeConnectivity;
                            childNode = eeglink_legacy_treenode('dummy', ['Dynamic'], [], 0);
                            childNodeDyn=childNode;
                            [I] = imread('Icons/dynamic_icon.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            
                            % %                             delta
                            try
                                alleegs_preprocessed_src_conn{i}.conn.dynamic.delta;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Delta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
 % %                             theta
                            try
                                alleegs_preprocessed_src_conn{i}.conn.dynamic.theta;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Theta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
   % %                             alpha
                            try
                                alleegs_preprocessed_src_conn{i}.conn.dynamic.alpha;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Alpha'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
% %                             beta
                            try
                                alleegs_preprocessed_src_conn{i}.conn.dynamic.beta;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Beta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
  % %                             Gamma
                            try
                                alleegs_preprocessed_src_conn{i}.conn.dynamic.gamma;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Gamma'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
 % %                             BB
                            try
                                alleegs_preprocessed_src_conn{i}.conn.dynamic.bb;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Broadband'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
   % %                             delta
                            try
                                alleegs_preprocessed_src_conn{i}.conn.dynamic.custom;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Custom'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
                            
                            catch
                            end
                            
                            catch
                            end
        catch
        end
        
 catch
 end
 
 
 try
    alleegs_src{i};
            if( size(alleegs_src{i},2))
        parent = childNodeS;
        childNode = eeglink_legacy_treenode('dummy', 'Reconstructed EEG', [], 0);
        childNodeRec=childNode;
        [I] = imread('Icons/javaImage_eeg.png');
        javaImage_eeg = im2java(I);
        childNode.setIcon(javaImage_eeg);
        treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
        % expand to show added child
        tree.setSelectedNode( childNode );
        % insure additional nodes are added to parent
        tree.setSelectedNode( parent );

                                    try
                                alleegs_src_conn{i}.conn;
                                 parent = childNodeRec;
                            childNode = eeglink_legacy_treenode('dummy', ['Connectivity'], [], 0);
                            childNodeConnectivity=childNode;
                            [I] = imread('Icons/connectivity_icon.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            
                            try
                                alleegs_src_conn{subjIndex}.conn.static;
                                parent = childNodeConnectivity;
                            childNode = eeglink_legacy_treenode('dummy', ['Static'], [], 0);
                            childNodeStat=childNode;
                            [I] = imread('Icons/static_icon.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
% %                             delta
                            try
                                alleegs_src_conn{subjIndex}.conn.static.delta;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Delta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
 % %                             theta
                            try
                                alleegs_src_conn{subjIndex}.conn.static.theta;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Theta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
   % %                             alpha
                            try
                                alleegs_src_conn{subjIndex}.conn.static.alpha;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Alpha'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
% %                             beta
                            try
                                alleegs_src_conn{subjIndex}.conn.static.beta;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Beta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
  % %                             Gamma
                            try
                                alleegs_src_conn{subjIndex}.conn.static.gamma;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Gamma'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
 % %                             BB
                            try
                                alleegs_src_conn{subjIndex}.conn.static.bb;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Broadband'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
   % %                             delta
                            try
                                alleegs_src_conn{subjIndex}.conn.static.custom;
                                parent = childNodeStat;
                            childNode = eeglink_legacy_treenode('dummy', ['Custom'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
                  
                            
                            catch
                            end
                            
                            
                             try
                                alleegs_src_conn{subjIndex}.conn.dynamic;
                                parent = childNodeConnectivity;
                            childNode = eeglink_legacy_treenode('dummy', ['Dynamic'], [], 0);
                            childNodeDyn=childNode;
                            [I] = imread('Icons/dynamic_icon.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            
                            % %                             delta
                            try
                                alleegs_src_conn{subjIndex}.conn.dynamic.delta;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Delta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
 % %                             theta
                            try
                                alleegs_src_conn{subjIndex}.conn.dynamic.theta;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Theta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
   % %                             alpha
                            try
                                alleegs_src_conn{subjIndex}.conn.dynamic.alpha;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Alpha'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
% %                             beta
                            try
                                alleegs_src_conn{subjIndex}.conn.dynamic.beta;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Beta'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
  % %                             Gamma
                            try
                                alleegs_src_conn{subjIndex}.conn.dynamic.gamma;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Gamma'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
 % %                             BB
                            try
                                alleegs_src_conn{subjIndex}.conn.dynamic.bb;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Broadband'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
   % %                             delta
                            try
                                alleegs_src_conn{subjIndex}.conn.dynamic.custom;
                                parent = childNodeDyn;
                            childNode = eeglink_legacy_treenode('dummy', ['Custom'], [], 0);
                            [I] = imread('Icons/icon_conn.png');
                            javaImage_eeg = im2java(I);
                            childNode.setIcon(javaImage_eeg);
                            treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
                            % expand to show added child
                            tree.setSelectedNode( childNode );
                            % insure additional nodes are added to parent
                            tree.setSelectedNode( parent );
                            catch
                            end
                            
                            catch
                            end
                            
                            catch
                            end

            end
 catch
            end
end
waitbar(1,f,'Completed');
close(f);

% --------------------------------------------------------------------
function save_mb_Callback(hObject, eventdata, handles)
% hObject    handle to save_mb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global numberSubjects;
global allsubjects;
global alleegs; 
global alleegs_preprocessed;
global alleegs_preprocessed_interp;
global allepochs;
global allepochs_preprocessed;
global allepochs_preprocessed_interp;
global allmodels;
global allnoise;
global alleegs_src;
global allepochs_src;
global alleegs_preprocessed_src;
global allepochs_preprocessed_src;
global alleegs_src_conn;
global allepochs_src_conn;
global alleegs_preprocessed_src_conn;
global allepochs_preprocessed_src_conn;

EEGNET.numberSubjects=numberSubjects;
EEGNET.allsubjects=allsubjects;
EEGNET.alleegs=alleegs; 
EEGNET.alleegs_preprocessed=alleegs_preprocessed;
EEGNET.alleegs_preprocessed_interp=alleegs_preprocessed_interp;
EEGNET.allepochs=allepochs;
EEGNET.allepochs_preprocessed=allepochs_preprocessed;
EEGNET.allepochs_preprocessed_interp=allepochs_preprocessed_interp;
EEGNET.allmodels=allmodels;
EEGNET.allnoise=allnoise;
EEGNET.alleegs_src=alleegs_src;
EEGNET.allepochs_src=allepochs_src;
EEGNET.alleegs_preprocessed_src=alleegs_preprocessed_src;
EEGNET.allepochs_preprocessed_src=allepochs_preprocessed_src;
EEGNET.alleegs_src_conn=alleegs_src_conn;
EEGNET.allepochs_src_conn=allepochs_src_conn;
EEGNET.alleegs_preprocessed_src_conn=alleegs_preprocessed_src_conn;
EEGNET.allepochs_preprocessed_src_conn=allepochs_preprocessed_src_conn;

[filename, filepath] = uiputfile('*.mat', 'Save the database:');
if isequal(filename,0)||isequal(filepath,0)
    return
else
    FileName = fullfile(filepath, filename);
save(FileName, 'EEGNET', '-v7.3');
end
% --------------------------------------------------------------------
function quit_mb_Callback(hObject, eventdata, handles)
% hObject    handle to quit_mb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Hint: delete(hObject) closes the figure
  selection = questdlg('Are you sure you want to quit EEGLink?',...
       'Close Request',...
       'Yes','No','Save and quit','Save and quit');
    switch selection
       case 'Yes'
           global numberSubjects;
         global allsubjects;
         global alleegs;
         global alleegs_preprocessed;
         global alleegs_preprocessed_interp;

         global allepochs;
         global allepochs_preprocessed;
         global allepochs_preprocessed_interp;

         global allmodels;
         global allnoise;
         global alleegs_src;
         global allepochs_src;
         global alleegs_preprocessed_src;
         global allepochs_preprocessed_src;
         global alleegs_src_conn;
         global allepochs_src_conn;
         global alleegs_preprocessed_src_conn;
         global allepochs_preprocessed_src_conn;

         % load('data/GlobalData.mat');
         % % alleegs=cell array of EEGlab structures.
         numberSubjects=0;
         allepochs_preprocessed_interp={};
         allsubjects=struct();
         alleegs={};
         alleegs_preprocessed={};
         allepochs={};
         allepochs_preprocessed={};
         alleegs_preprocessed_src={};
         allepochs_src={};
         allepochs_preprocessed_src={};
         alleegs_src={};
         alleegs_src_conn={};
         allepochs_src_conn={};
         alleegs_preprocessed_src_conn={};
         allepochs_preprocessed_src_conn={};
         allmodels={};
         allnoise={};
         clear all;
          delete(gcf)
       case 'No'
       return
        case 'Save and quit'
            global numberSubjects;
 global allsubjects;
 global alleegs;
 global alleegs_preprocessed;
 global alleegs_preprocessed_interp;
 global allepochs;
 global allepochs_preprocessed;
 global allepochs_preprocessed_interp;
 global allmodels;
 global allnoise;
 global alleegs_src;
 global allepochs_src;
 global alleegs_preprocessed_src;
 global allepochs_preprocessed_src;
 global alleegs_src_conn;
 global allepochs_src_conn;
 global alleegs_preprocessed_src_conn;
 global allepochs_preprocessed_src_conn;

 EEGNET.numberSubjects=numberSubjects;
 EEGNET.allsubjects=allsubjects;
 EEGNET.alleegs=alleegs;
 EEGNET.alleegs_preprocessed=alleegs_preprocessed;
 EEGNET.alleegs_preprocessed_interp=alleegs_preprocessed_interp;
 EEGNET.allepochs=allepochs;
 EEGNET.allepochs_preprocessed=allepochs_preprocessed;
 EEGNET.allepochs_preprocessed_interp=allepochs_preprocessed_interp;
 EEGNET.allmodels=allmodels;
 EEGNET.allnoise=allnoise;
 EEGNET.alleegs_src=alleegs_src;
 EEGNET.allepochs_src=allepochs_src;
 EEGNET.alleegs_preprocessed_src=alleegs_preprocessed_src;
 EEGNET.allepochs_preprocessed_src=allepochs_preprocessed_src;
 EEGNET.alleegs_src_conn=alleegs_src_conn;
 EEGNET.allepochs_src_conn=allepochs_src_conn;
 EEGNET.alleegs_preprocessed_src_conn=alleegs_preprocessed_src_conn;
 EEGNET.allepochs_preprocessed_src_conn=allepochs_preprocessed_src_conn;

 [filename, filepath] = uiputfile('*.mat', 'Save the database:');
 FileName = fullfile(filepath, filename);
 save(FileName, 'EEGNET', '-v7.3');
         clear all;
          delete(gcf)

    end
 % delete(hObject);



% --------------------------------------------------------------------
function eeg_mb_Callback(hObject, eventdata, handles)
% hObject    handle to eeg_mb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --------------------------------------------------------------------
function elec_mb_Callback(hObject, eventdata, handles)
% hObject    handle to elec_mb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --- Executes on slider movement.
function sWindow_Callback(hObject, eventdata, handles)
% hObject    handle to sWindow (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'Value') returns position of slider
%        get(hObject,'Min') and get(hObject,'Max') to determine range of slider


% --------------------------------------------------------------------
function team_mb_Callback(hObject, eventdata, handles)
% hObject    handle to team_mb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
eeglink_about_credits();

% --------------------------------------------------------------------
function site_mb_Callback(hObject, eventdata, handles)
% hObject    handle to site_mb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
web('https://github.com/AyaKabbara/EEGLINK', '-browser')


% --------------------------------------------------------------------
function subjectset_mb_Callback(hObject, eventdata, handles)
% hObject    handle to subjectset_mb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global allsubjects;
global alleegs;
global numberSubjects;
global tree;
global treeModel;
global rootNode;
global javaImage_subj;
import javax.swing.*
import javax.swing.tree.*;

% % The user should load an array cell.mat containing the subjects structures
% each struct has: sname, srate, data (channels x samples), channelfile
% file
addpath(genpath('external/eeglab13_1_1b'));   

[filename,pathname]=uigetfile({'*.mat','Import subject set (*.mat)'});
if isequal(filename,0)||isequal(pathname,0)
    return
else
    fpath=fullfile(pathname,filename);
    cellOut=struct2cell(load(fpath));
    subjectset=(cellOut{1})
end
nbsubjects=length(subjectset);
numberSubjects=length(allsubjects);
for s=1:nbsubjects
    try
        EEG=writeEEGLAB_struct(subjectset{s}.data,subjectset{s}.srate,subjectset{s}.sname,filename,pathname,subjectset{s}.channelfile);
        numberSubjects=numberSubjects+1;
        allsubjects.names{numberSubjects}=subjectset{s}.sname;
        alleegs{numberSubjects}=EEG;
        parent = rootNode;
        childNode = eeglink_legacy_treenode('dummy', ['S_' subjectset{s}.sname], [], 0);
        childNode.setIcon(javaImage_subj);
        treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
        % expand to show added child
        tree.setSelectedNode( childNode );
        % insure additional nodes are added to parent
        tree.setSelectedNode( parent );
        
         parent = childNode;
        childNode = eeglink_legacy_treenode('dummy', 'EEG', [], 0);
        [I] = imread('Icons/javaImage_eeg.png');
        javaImage_eeg = im2java(I);
        childNode.setIcon(javaImage_eeg);
        treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
        % expand to show added child
        tree.setSelectedNode( childNode );
        % insure additional nodes are added to parent
        tree.setSelectedNode( parent );
    catch
        msgbox('Please check the format of the subject set ');
    end
end


% --------------------------------------------------------------------
function bids_mb_Callback(hObject, eventdata, handles)
% hObject    handle to bids_mb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global allsubjects;
global numberSubjects;
global alleegs;
global tree;
global treeModel;
global rootNode;
global javaImage_subj;
import javax.swing.*
import javax.swing.tree.*;


directoryBIDS=uigetdir(matlabroot,'Select BIDS folder');

if isequal(directoryBIDS,0)
    return
else

addpath(genpath('bids-matlab-tools-master')); 
addpath(genpath('external/eeglab13_1_1b')); 
[MyAllEEGs,Mynames] = pop_importbids_AK(directoryBIDS);

if (numberSubjects>0)
    for i=1:length(Mynames)   
        

        subjname = Mynames{i};
        if(find(strcmp(allsubjects.names, subjname)))
       myicon = imread('Icons/logo_new_eegnet.png');
       msgbox(['The subject  ' subjname 'cannot be imported as the same name already exists'],'Warning','custom',myicon);  
        else
        numberSubjects=numberSubjects+1;
        alleegs{numberSubjects}=MyAllEEGs{i};
        allsubjects.names{numberSubjects}=subjname;
        parent = rootNode;
        childNode = eeglink_legacy_treenode('dummy', ['S_' subjname], [], 0);
        childNode.setIcon(javaImage_subj);
        treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
        % expand to show added child
        tree.setSelectedNode( childNode );
        % insure additional nodes are added to parent
        tree.setSelectedNode( parent );
        
        parent = childNode;
        childNode = eeglink_legacy_treenode('dummy', 'EEG', [], 0);
        [I] = imread('Icons/javaImage_eeg.png');
        javaImage_eeg = im2java(I);
        childNode.setIcon(javaImage_eeg);
        treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
        % expand to show added child
        tree.setSelectedNode( childNode );
        % insure additional nodes are added to parent
        tree.setSelectedNode( parent );

            end
    end

    else
        alleegs=MyAllEEGs;
        allsubjects.names=Mynames;
        numberSubjects=length(Mynames);
            for i=1:length(Mynames)    
         parent = rootNode;
        childNode = eeglink_legacy_treenode('dummy', ['S_' Mynames{i}], [], 0);
        childNode.setIcon(javaImage_subj);
        treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
        % expand to show added child
        tree.setSelectedNode( childNode );
        % insure additional nodes are added to parent
        tree.setSelectedNode( parent );
        
        parent = childNode;
        childNode = eeglink_legacy_treenode('dummy', 'EEG', [], 0);
        [I] = imread('Icons/javaImage_eeg.png');
        javaImage_eeg = im2java(I);
        childNode.setIcon(javaImage_eeg);
        treeModel.insertNodeInto(childNode,parent,parent.getChildCount()); 
        % expand to show added child
        tree.setSelectedNode( childNode );
        % insure additional nodes are added to parent
        tree.setSelectedNode( parent );

            end
end
end

% --------------------------------------------------------------------
function dyn_SL_mb_Callback(hObject, eventdata, handles)
% hObject    handle to dyn_SL_mb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
dyn_SL1

% --------------------------------------------------------------------
function dyn_GL_mb_Callback(hObject, eventdata, handles)
% hObject    handle to dyn_GL_mb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
Form_DA_GA


% --- Executes when user attempts to close figure1.
function figure1_CloseRequestFcn(hObject, eventdata, handles)
% hObject    handle to figure1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Hint: delete(hObject) closes the figure
  selection = questdlg('Are you sure you want to quit EEGLink?',...
       'Close Request',...
       'Yes','No','Save and quit','Save and quit');
    switch selection
       case 'Yes'
           global numberSubjects;
         global allsubjects;
         global alleegs;
         global alleegs_preprocessed;
         global alleegs_preprocessed_interp;

         global allepochs;
         global allepochs_preprocessed;
         global allepochs_preprocessed_interp;

         global allmodels;
         global allnoise;
         global alleegs_src;
         global allepochs_src;
         global alleegs_preprocessed_src;
         global allepochs_preprocessed_src;
         global alleegs_src_conn;
         global allepochs_src_conn;
         global alleegs_preprocessed_src_conn;
         global allepochs_preprocessed_src_conn;

         % load('data/GlobalData.mat');
         % % alleegs=cell array of EEGlab structures.
         numberSubjects=0;
         allepochs_preprocessed_interp={};
         allsubjects=struct();
         alleegs={};
         alleegs_preprocessed={};
         allepochs={};
         allepochs_preprocessed={};
         alleegs_preprocessed_src={};
         allepochs_src={};
         allepochs_preprocessed_src={};
         alleegs_src={};
         alleegs_src_conn={};
         allepochs_src_conn={};
         alleegs_preprocessed_src_conn={};
         allepochs_preprocessed_src_conn={};
         allmodels={};
         allnoise={};
         clear all;
          delete(gcf)
       case 'No'
       return
        case 'Save and quit'
            global numberSubjects;
 global allsubjects;
 global alleegs;
 global alleegs_preprocessed;
 global alleegs_preprocessed_interp;
 global allepochs;
 global allepochs_preprocessed;
 global allepochs_preprocessed_interp;
 global allmodels;
 global allnoise;
 global alleegs_src;
 global allepochs_src;
 global alleegs_preprocessed_src;
 global allepochs_preprocessed_src;
 global alleegs_src_conn;
 global allepochs_src_conn;
 global alleegs_preprocessed_src_conn;
 global allepochs_preprocessed_src_conn;

 EEGNET.numberSubjects=numberSubjects;
 EEGNET.allsubjects=allsubjects;
 EEGNET.alleegs=alleegs;
 EEGNET.alleegs_preprocessed=alleegs_preprocessed;
 EEGNET.alleegs_preprocessed_interp=alleegs_preprocessed_interp;
 EEGNET.allepochs=allepochs;
 EEGNET.allepochs_preprocessed=allepochs_preprocessed;
 EEGNET.allepochs_preprocessed_interp=allepochs_preprocessed_interp;
 EEGNET.allmodels=allmodels;
 EEGNET.allnoise=allnoise;
 EEGNET.alleegs_src=alleegs_src;
 EEGNET.allepochs_src=allepochs_src;
 EEGNET.alleegs_preprocessed_src=alleegs_preprocessed_src;
 EEGNET.allepochs_preprocessed_src=allepochs_preprocessed_src;
 EEGNET.alleegs_src_conn=alleegs_src_conn;
 EEGNET.allepochs_src_conn=allepochs_src_conn;
 EEGNET.alleegs_preprocessed_src_conn=alleegs_preprocessed_src_conn;
 EEGNET.allepochs_preprocessed_src_conn=allepochs_preprocessed_src_conn;

 [filename, filepath] = uiputfile('*.mat', 'Save the database:');
 FileName = fullfile(filepath, filename);
 save(FileName, 'EEGNET', '-v7.3');
         clear all;
          delete(gcf)

    end
 % delete(hObject);
