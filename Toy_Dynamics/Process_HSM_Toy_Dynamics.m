% Process_Hierarchy_of_Supported_Modules
% Toy_Dynamics
clear; close all; clc



%% Genearate, Data for Toy Dynamics
% 
% varsT = struct;
% varsT.nBins = 8;
% varsT.std = 0.5;
% varsT.rep = 1;
% varsT.iter = 40;
% varsT.order = 'regular';% 'regular' or 'random'
% varsT = TD_gen( varsT );
% 
% varsT_regular = varsT;
% 
% % -------------------------------------------------------------------------
% 
% varsT = struct;
% varsT.nBins = 8;
% varsT.std = 0.5;
% varsT.rep = 1;
% varsT.iter = 40;
% varsT.order = 'random';% 'regular' or 'random'
% varsT = TD_gen( varsT );
% 
% varsT_random = varsT;
% 
% % -------------------------------------------------------------------------
% 
% varsT_regular_shift = varsT_regular;
% varsT_regular_shift.data = circshift( varsT_regular_shift.data, -2 * varsT_regular_shift.nBins * 4, 2 );
% varsT_regular_shift.index = circshift( varsT_regular_shift.index, -2 * varsT_regular_shift.nBins * 4, 2 );
% 
% % -------------------------------------------------------------------------
% 
% varsT_random_shift = varsT_random;
% varsT_random_shift.data = circshift( varsT_random_shift.data, -2 * varsT_random_shift.nBins * 4, 2 );
% varsT_random_shift.index = circshift( varsT_random_shift.index, -2 * varsT_random_shift.nBins * 4, 2 );
% 
% % -------------------------------------------------------------------------
% 
% nBins = 20;
% 
% data = varsT_regular.data;
% edges = SD_getEdges( data, nBins );
% data = SD_getStates( data, edges );
% data = data ./ nBins;
% data_regular = data;
% 
% data = varsT_random.data;
% edges = SD_getEdges( data, nBins );
% data = SD_getStates( data, edges );
% data = data ./ nBins;
% data_random = data;
% 
% % -------------------------------------------------------------------------
% 
% save( 'Storage_Toy_Dynamics_Data.mat', ...
%     'varsT_regular', 'varsT_random', 'data_regular', 'data_random', ...
%     '-v7.3' )
% 

%% Generate, initial HSM for Toy Dynamics
% 
% load( 'Storage_Toy_Dynamics_Data.mat' )
% 
% % -------------------------------------------------------------------------
% 
% vars = struct;
% vars.N_inputs = [ size( data_regular, 1 ) ];% numbers of input units, (1) X (N), where N represent the number of modality.
% vars = HSM_defaultStr( vars );
% vars = HSM_initialize( vars );
% 
% vars_1 = vars;
% 
% % -------------------------------------------------------------------------
% 
% save( 'Storage_Toy_Dynamics_HSM_Initial.mat', ...
%     'vars_1', ...
%     '-v7.3' )
% 

%% Process, Toy Dynamics for regular-1-data
% 
% load( 'Storage_Toy_Dynamics_Data.mat' )
% load( 'Storage_Toy_Dynamics_HSM_Initial.mat' )
% 
% % -------------------------------------------------------------------------
% 
% vars = vars_1;
% vars = HSM_defaultAct( vars );
% vars.C_activation = repmat( vars.C_activation( 2 ), [ 1, 3 ] );
% vars.C_recurrent_module = 0;
% vars.C_recurrent_unit = 0;
% 
% vars_regular_0 = {};
% act_regular_0 = {};
% 
% vars.learning = 'off';% 'on', 'off', or 'assign'.
% [ vars, act ] = woM_process_GPU( vars, [ data_regular ] );
% 
% vars_regular_0{ 1, 1 } = vars;
% act_regular_0{ 1, 1 } = act;
% 
% save( 'Storage_Toy_Dynamics_HSM_Process_regular_1.mat', ...
%     'vars_regular_0', 'act_regular_0', ...
%     '-v7.3' )
% 
% disp( [ 'Procedure ', num2str( 0 ), ' Complete!' ] )
% 
% % -------------------------------------------------------------------------
% 
% for iter_out = 1 : 5
% 
%     vars.learning = 'on';% 'on', 'off', or 'assign'.
%     for iter_in = 1 : 2
%         [ vars, ~ ] = woM_process_GPU( vars, [ data_regular ] );
%     end
% 
%     vars.learning = 'off';% 'on', 'off', or 'assign'.
%     [ vars, act ] = woM_process_GPU( vars, [ data_regular ] );
% 
%     vars_regular_0{ 1 + iter_out, 1 } = vars;
%     act_regular_0{ 1 + iter_out, 1 } = act;
% 
%     save( 'Storage_Toy_Dynamics_HSM_Process_regular_1.mat', ...
%         'vars_regular_0', 'act_regular_0', ...
%         '-v7.3' )
% 
%     disp( [ 'Procedure ', num2str( 0 ), '-', num2str( iter_out ), ' Complete!' ] )
% 
% end
% 
% % -------------------------------------------------------------------------
% 
% vars = vars_1;
% vars = HSM_defaultAct( vars );
% vars.C_recurrent_unit = 0;
% 
% vars_regular_1 = {};
% act_regular_1 = {};
% 
% vars.learning = 'off';% 'on', 'off', or 'assign'.
% [ vars, act ] = HSM_process_GPU( vars, [ data_regular ] );
% 
% vars_regular_1{ 1, 1 } = vars;
% act_regular_1{ 1, 1 } = act;
% 
% save( 'Storage_Toy_Dynamics_HSM_Process_regular_1.mat', ...
%     'vars_regular_0', 'act_regular_0', ...
%     'vars_regular_1', 'act_regular_1', ...
%     '-v7.3' )
% 
% disp( [ 'Procedure ', num2str( 1 ), ' Complete!' ] )
% 
% % -------------------------------------------------------------------------
% 
% for iter_out = 1 : 5
% 
%     vars.learning = 'on';% 'on', 'off', or 'assign'.
%     for iter_in = 1 : 2
%         [ vars, ~ ] = HSM_process_GPU( vars, [ data_regular ] );
%     end
% 
%     vars.learning = 'off';% 'on', 'off', or 'assign'.
%     [ vars, act ] = HSM_process_GPU( vars, [ data_regular ] );
% 
%     vars_regular_1{ 1 + iter_out, 1 } = vars;
%     act_regular_1{ 1 + iter_out, 1 } = act;
% 
%     save( 'Storage_Toy_Dynamics_HSM_Process_regular_1.mat', ...
%         'vars_regular_0', 'act_regular_0', ...
%         'vars_regular_1', 'act_regular_1', ...
%         '-v7.3' )
% 
%     disp( [ 'Procedure ', num2str( 1 ), '-', num2str( iter_out ), ' Complete!' ] )
% 
% end
% 
% % -------------------------------------------------------------------------
% 
% vars = vars_1;
% vars = HSM_defaultAct( vars );
% vars.C_recurrent_unit = 0.25;
% 
% vars_regular_2 = {};
% act_regular_2 = {};
% 
% vars.learning = 'off';% 'on', 'off', or 'assign'.
% [ vars, act ] = HSM_process_GPU( vars, [ data_regular ] );
% 
% vars_regular_2{ 1, 1 } = vars;
% act_regular_2{ 1, 1 } = act;
% 
% save( 'Storage_Toy_Dynamics_HSM_Process_regular_1.mat', ...
%     'vars_regular_0', 'act_regular_0', ...
%     'vars_regular_1', 'act_regular_1', ...
%     'vars_regular_2', 'act_regular_2', ...
%     '-v7.3' )
% 
% disp( [ 'Procedure ', num2str( 2 ), ' Complete!' ] )
% 
% % -------------------------------------------------------------------------
% 
% for iter_out = 1 : 5
% 
%     vars.learning = 'on';% 'on', 'off', or 'assign'.
%     for iter_in = 1 : 2
%         [ vars, ~ ] = HSM_process_GPU( vars, [ data_regular ] );
%     end
% 
%     vars.learning = 'off';% 'on', 'off', or 'assign'.
%     [ vars, act ] = HSM_process_GPU( vars, [ data_regular ] );
% 
%     vars_regular_2{ 1 + iter_out, 1 } = vars;
%     act_regular_2{ 1 + iter_out, 1 } = act;
% 
%     save( 'Storage_Toy_Dynamics_HSM_Process_regular_1.mat', ...
%         'vars_regular_0', 'act_regular_0', ...
%         'vars_regular_1', 'act_regular_1', ...
%         'vars_regular_2', 'act_regular_2', ...
%         '-v7.3' )
% 
%     disp( [ 'Procedure ', num2str( 2 ), '-', num2str( iter_out ), ' Complete!' ] )
% 
% end
% 
% % -------------------------------------------------------------------------
% 
% vars = vars_1;
% vars = HSM_defaultAct( vars );
% 
% vars_regular_3 = {};
% act_regular_3 = {};
% 
% vars.learning = 'off';% 'on', 'off', or 'assign'.
% [ vars, act ] = HSM_process_GPU( vars, [ data_regular ] );
% 
% vars_regular_3{ 1, 1 } = vars;
% act_regular_3{ 1, 1 } = act;
% 
% save( 'Storage_Toy_Dynamics_HSM_Process_regular_1.mat', ...
%     'vars_regular_0', 'act_regular_0', ...
%     'vars_regular_1', 'act_regular_1', ...
%     'vars_regular_2', 'act_regular_2', ...
%     'vars_regular_3', 'act_regular_3', ...
%     '-v7.3' )
% 
% disp( [ 'Procedure ', num2str( 3 ), ' Complete!' ] )
% 
% % -------------------------------------------------------------------------
% 
% for iter_out = 1 : 5
% 
%     vars.learning = 'on';% 'on', 'off', or 'assign'.
%     for iter_in = 1 : 2
%         [ vars, ~ ] = HSM_process_GPU( vars, [ data_regular ] );
%     end
% 
%     vars.learning = 'off';% 'on', 'off', or 'assign'.
%     [ vars, act ] = HSM_process_GPU( vars, [ data_regular ] );
% 
%     vars_regular_3{ 1 + iter_out, 1 } = vars;
%     act_regular_3{ 1 + iter_out, 1 } = act;
% 
%     save( 'Storage_Toy_Dynamics_HSM_Process_regular_1.mat', ...
%         'vars_regular_0', 'act_regular_0', ...
%         'vars_regular_1', 'act_regular_1', ...
%         'vars_regular_2', 'act_regular_2', ...
%         'vars_regular_3', 'act_regular_3', ...
%         '-v7.3' )
% 
%     disp( [ 'Procedure ', num2str( 3 ), '-', num2str( iter_out ), ' Complete!' ] )
% 
% end
% 

%% Process, Toy Dynamics for random-1-data
% 
% load( 'Storage_Toy_Dynamics_Data.mat' )
% load( 'Storage_Toy_Dynamics_HSM_Initial.mat' )
% 
% % -------------------------------------------------------------------------
% 
% vars = vars_1;
% vars = HSM_defaultAct( vars );
% vars.C_activation = repmat( vars.C_activation( 2 ), [ 1, 3 ] );
% vars.C_recurrent_module = 0;
% vars.C_recurrent_unit = 0;
% 
% vars_random_0 = {};
% act_random_0 = {};
% 
% vars.learning = 'off';% 'on', 'off', or 'assign'.
% [ vars, act ] = woM_process_GPU( vars, [ data_random ] );
% 
% vars_random_0{ 1, 1 } = vars;
% act_random_0{ 1, 1 } = act;
% 
% save( 'Storage_Toy_Dynamics_HSM_Process_random_1.mat', ...
%     'vars_random_0', 'act_random_0', ...
%     '-v7.3' )
% 
% disp( [ 'Procedure ', num2str( 0 ), ' Complete!' ] )
% 
% % -------------------------------------------------------------------------
% 
% for iter_out = 1 : 5
% 
%     vars.learning = 'on';% 'on', 'off', or 'assign'.
%     for iter_in = 1 : 2
%         [ vars, ~ ] = woM_process_GPU( vars, [ data_random ] );
%     end
% 
%     vars.learning = 'off';% 'on', 'off', or 'assign'.
%     [ vars, act ] = woM_process_GPU( vars, [ data_random ] );
% 
%     vars_random_0{ 1 + iter_out, 1 } = vars;
%     act_random_0{ 1 + iter_out, 1 } = act;
% 
%     save( 'Storage_Toy_Dynamics_HSM_Process_random_1.mat', ...
%         'vars_random_0', 'act_random_0', ...
%         '-v7.3' )
% 
%     disp( [ 'Procedure ', num2str( 0 ), '-', num2str( iter_out ), ' Complete!' ] )
% 
% end
% 
% % -------------------------------------------------------------------------
% 
% vars = vars_1;
% vars = HSM_defaultAct( vars );
% vars.C_recurrent_unit = 0;
% 
% vars_random_1 = {};
% act_random_1 = {};
% 
% vars.learning = 'off';% 'on', 'off', or 'assign'.
% [ vars, act ] = HSM_process_GPU( vars, [ data_random ] );
% 
% vars_random_1{ 1, 1 } = vars;
% act_random_1{ 1, 1 } = act;
% 
% save( 'Storage_Toy_Dynamics_HSM_Process_random_1.mat', ...
%     'vars_random_0', 'act_random_0', ...
%     'vars_random_1', 'act_random_1', ...
%     '-v7.3' )
% 
% disp( [ 'Procedure ', num2str( 1 ), ' Complete!' ] )
% 
% % -------------------------------------------------------------------------
% 
% for iter_out = 1 : 5
% 
%     vars.learning = 'on';% 'on', 'off', or 'assign'.
%     for iter_in = 1 : 2
%         [ vars, ~ ] = HSM_process_GPU( vars, [ data_random ] );
%     end
% 
%     vars.learning = 'off';% 'on', 'off', or 'assign'.
%     [ vars, act ] = HSM_process_GPU( vars, [ data_random ] );
% 
%     vars_random_1{ 1 + iter_out, 1 } = vars;
%     act_random_1{ 1 + iter_out, 1 } = act;
% 
%     save( 'Storage_Toy_Dynamics_HSM_Process_random_1.mat', ...
%         'vars_random_0', 'act_random_0', ...
%         'vars_random_1', 'act_random_1', ...
%         '-v7.3' )
% 
%     disp( [ 'Procedure ', num2str( 1 ), '-', num2str( iter_out ), ' Complete!' ] )
% 
% end
% 
% % -------------------------------------------------------------------------
% 
% vars = vars_1;
% vars = HSM_defaultAct( vars );
% vars.C_recurrent_unit = 0.25;
% 
% vars_random_2 = {};
% act_random_2 = {};
% 
% vars.learning = 'off';% 'on', 'off', or 'assign'.
% [ vars, act ] = HSM_process_GPU( vars, [ data_random ] );
% 
% vars_random_2{ 1, 1 } = vars;
% act_random_2{ 1, 1 } = act;
% 
% save( 'Storage_Toy_Dynamics_HSM_Process_random_1.mat', ...
%     'vars_random_0', 'act_random_0', ...
%     'vars_random_1', 'act_random_1', ...
%     'vars_random_2', 'act_random_2', ...
%     '-v7.3' )
% 
% disp( [ 'Procedure ', num2str( 2 ), ' Complete!' ] )
% 
% % -------------------------------------------------------------------------
% 
% for iter_out = 1 : 5
% 
%     vars.learning = 'on';% 'on', 'off', or 'assign'.
%     for iter_in = 1 : 2
%         [ vars, ~ ] = HSM_process_GPU( vars, [ data_random ] );
%     end
% 
%     vars.learning = 'off';% 'on', 'off', or 'assign'.
%     [ vars, act ] = HSM_process_GPU( vars, [ data_random ] );
% 
%     vars_random_2{ 1 + iter_out, 1 } = vars;
%     act_random_2{ 1 + iter_out, 1 } = act;
% 
%     save( 'Storage_Toy_Dynamics_HSM_Process_random_1.mat', ...
%         'vars_random_0', 'act_random_0', ...
%         'vars_random_1', 'act_random_1', ...
%         'vars_random_2', 'act_random_2', ...
%         '-v7.3' )
% 
%     disp( [ 'Procedure ', num2str( 2 ), '-', num2str( iter_out ), ' Complete!' ] )
% 
% end
% 
% % -------------------------------------------------------------------------
% 
% vars = vars_1;
% vars = HSM_defaultAct( vars );
% 
% vars_random_3 = {};
% act_random_3 = {};
% 
% vars.learning = 'off';% 'on', 'off', or 'assign'.
% [ vars, act ] = HSM_process_GPU( vars, [ data_random ] );
% 
% vars_random_3{ 1, 1 } = vars;
% act_random_3{ 1, 1 } = act;
% 
% save( 'Storage_Toy_Dynamics_HSM_Process_random_1.mat', ...
%     'vars_random_0', 'act_random_0', ...
%     'vars_random_1', 'act_random_1', ...
%     'vars_random_2', 'act_random_2', ...
%     'vars_random_3', 'act_random_3', ...
%     '-v7.3' )
% 
% disp( [ 'Procedure ', num2str( 3 ), ' Complete!' ] )
% 
% % -------------------------------------------------------------------------
% 
% for iter_out = 1 : 5
% 
%     vars.learning = 'on';% 'on', 'off', or 'assign'.
%     for iter_in = 1 : 2
%         [ vars, ~ ] = HSM_process_GPU( vars, [ data_random ] );
%     end
% 
%     vars.learning = 'off';% 'on', 'off', or 'assign'.
%     [ vars, act ] = HSM_process_GPU( vars, [ data_random ] );
% 
%     vars_random_3{ 1 + iter_out, 1 } = vars;
%     act_random_3{ 1 + iter_out, 1 } = act;
% 
%     save( 'Storage_Toy_Dynamics_HSM_Process_random_1.mat', ...
%         'vars_random_0', 'act_random_0', ...
%         'vars_random_1', 'act_random_1', ...
%         'vars_random_2', 'act_random_2', ...
%         'vars_random_3', 'act_random_3', ...
%         '-v7.3' )
% 
%     disp( [ 'Procedure ', num2str( 3 ), '-', num2str( iter_out ), ' Complete!' ] )
% 
% end
% 

%% Evaluate, Toy Dynamics for regular-1-data
% 
% load( 'Storage_Toy_Dynamics_Data.mat' ) 
% load( 'Storage_Toy_Dynamics_HSM_Process_regular_1.mat' )
% 
% % -------------------------------------------------------------------------
% 
% varsT = varsT_regular;
% data = data_regular;
% 
% % -------------------------------------------------------------------------
% 
% idx_Tr = transpose( varsT.index( 1 : round( length( varsT.index ) / 2 ) ) );
% idx_Te = transpose( varsT.index( round( length( varsT.index ) / 2 ) + 1 : end ) );
% data_Tr = transpose( data( :, 1 : round( length( varsT.index ) / 2 ) ) );
% data_Te = transpose( data( :, round( length( varsT.index ) / 2 ) + 1 : end ) );
% Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
% idx_out = predict( Mdl, data_Te );
% acc1 = idx_out == idx_Te;
% 
% idx_Tr = transpose( varsT.index( round( length( varsT.index ) / 2 ) + 1 : end ) );
% idx_Te = transpose( varsT.index( 1 : round( length( varsT.index ) / 2 ) ) );
% data_Tr = transpose( data( :, round( length( varsT.index ) / 2 ) + 1 : end ) );
% data_Te = transpose( data( :, 1 : round( length( varsT.index ) / 2 ) ) );
% Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
% idx_out = predict( Mdl, data_Te );
% acc2 = idx_out == idx_Te;
% 
% acc = [ acc1; acc2 ];
% acc = reshape( acc, ( ( 2 * varsT.nBins ) * varsT.rep ), length( varsT.index ) / ( ( 2 * varsT.nBins ) * varsT.rep ) );
% acc_data = mean( acc, 2, 'omitnan' );
% 
% % -------------------------------------------------------------------------
% 
% act_pool = cell( 1, 2 * varsT.nBins );
% ct_pool = zeros( 1, 2 * varsT.nBins );
% for n = 1 : length( varsT.index ) / ( ( 2 * varsT.nBins ) * varsT.rep )
%     idx_seq = varsT.index( 1, ( n - 1 ) * ( ( 2 * varsT.nBins ) * varsT.rep ) + 1 );
%     ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%     act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = data( :, ( n - 1 ) * ( ( 2 * varsT.nBins ) * varsT.rep ) + [ 1 : ( ( 2 * varsT.nBins ) * varsT.rep ) ] );
% end
% for seq = 1 : 2 * varsT.nBins
%     act_pool{ 2, seq } = median( act_pool{ 1, seq }, 3, 'omitnan' );
%     act_pool{ 1, seq } = mean( act_pool{ 1, seq }, 3, 'omitnan' );
% end; clear seq
% m_data = act_pool;
% 
% % -------------------------------------------------------------------------
% 
% proj_data = {};
% for mm = 1 : 2
%     mActs = [];
%     for seq = 1 : 2 * varsT.nBins
%         mActs = [ mActs, m_data{ mm, seq } ];
%     end
%     [ ~, score, ~, ~, explained, ~ ] = pca( transpose( mActs ) );
%     score = transpose( score );
%     for seq = 1 : 2 * varsT.nBins
%         proj_data{ mm, seq } = score( 1 : 3, ( seq - 1 ) * ( 2 * varsT.nBins ) + [ 1 : 2 * varsT.nBins ] );
%     end
% end
% 
% % -------------------------------------------------------------------------
% 
% varss = vars_regular_0;
% acts = act_regular_0;
% acc_act = {};
% m_act = {};
% proj_act = {};
% for m1 = 1 : size( acts, 1 )
%     for m2 = 1 : size( acts, 2 )
%         vars = varss{ m1, m2 };
%         act = acts{ m1, m2 };
%         acth = HSM_split( vars, act );
%         for h = 1 : size( acth, 1 )
%             for k = 1 : size( acth, 2 )
%                 actt = acth{ h, k };
%                 if ~isempty( actt )
% 
%                     % -----------------------------------------------------
% 
%                     idx_Tr = transpose( varsT.index( 1 : round( length( varsT.index ) / 2 ) ) );
%                     idx_Te = transpose( varsT.index( round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     data_Tr = transpose( actt( :, 1 : round( length( varsT.index ) / 2 ) ) );
%                     data_Te = transpose( actt( :, round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                     idx_out = predict( Mdl, data_Te );
%                     acc1 = idx_out == idx_Te;
% 
%                     idx_Tr = transpose( varsT.index( round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     idx_Te = transpose( varsT.index( 1 : round( length( varsT.index ) / 2 ) ) );
%                     data_Tr = transpose( actt( :, round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     data_Te = transpose( actt( :, 1 : round( length( varsT.index ) / 2 ) ) );
%                     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                     idx_out = predict( Mdl, data_Te );
%                     acc2 = idx_out == idx_Te;
% 
%                     acc = [ acc1; acc2 ];
%                     acc = reshape( acc, ( ( 2 * varsT.nBins ) * varsT.rep ), length( varsT.index ) / ( ( 2 * varsT.nBins ) * varsT.rep ) );
%                     acc_act{ m1, m2 }{ h, k } = mean( acc, 2, 'omitnan' );
% 
%                     % -----------------------------------------------------
% 
%                     act_pool = cell( 1, 2 * varsT.nBins );
%                     ct_pool = zeros( 1, 2 * varsT.nBins );
%                     for n = 1 : length( varsT.index ) / ( ( 2 * varsT.nBins ) * varsT.rep )
%                         idx_seq = varsT.index( 1, ( n - 1 ) * ( ( 2 * varsT.nBins ) * varsT.rep ) + 1 );
%                         ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%                         act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = actt( :, ( n - 1 ) * ( ( 2 * varsT.nBins ) * varsT.rep ) + [ 1 : ( ( 2 * varsT.nBins ) * varsT.rep ) ] );
%                     end
%                     for seq = 1 : 2 * varsT.nBins
%                         act_pool{ 2, seq } = median( act_pool{ 1, seq }, 3, 'omitnan' );
%                         act_pool{ 1, seq } = mean( act_pool{ 1, seq }, 3, 'omitnan' );
%                     end
%                     m_act{ m1, m2 }{ h, k } = act_pool;
% 
%                     % -----------------------------------------------------
% 
%                     for mm = 1 : 2
%                         mActs = [];
%                         for seq = 1 : 2 * varsT.nBins
%                             mActs = [ mActs, m_act{ m1, m2 }{ h, k }{ mm, seq } ];
%                         end
%                         [ ~, score, ~, ~, explained, ~ ] = pca( transpose( mActs ) );
%                         score = transpose( score );
%                         for seq = 1 : 2 * varsT.nBins
%                             proj_act{ m1, m2 }{ h, k }{ mm, seq } = score( 1 : 3, ( seq - 1 ) * ( 2 * varsT.nBins ) + [ 1 : 2 * varsT.nBins ] );
%                         end
%                     end
% 
%                     % -----------------------------------------------------
% 
%                 end
%             end
%         end
%     end
% end
% acc_act_regular_0 = acc_act;
% m_act_regular_0 = m_act;
% proj_act_regular_0 = proj_act;
% 
% % -------------------------------------------------------------------------
% 
% varss = vars_regular_1;
% acts = act_regular_1;
% acc_act = {};
% m_act = {};
% proj_act = {};
% for m1 = 1 : size( acts, 1 )
%     for m2 = 1 : size( acts, 2 )
%         vars = varss{ m1, m2 };
%         act = acts{ m1, m2 };
%         acth = HSM_split( vars, act );
%         for h = 1 : size( acth, 1 )
%             for k = 1 : size( acth, 2 )
%                 actt = acth{ h, k };
%                 if ~isempty( actt )
% 
%                     % -----------------------------------------------------
% 
%                     idx_Tr = transpose( varsT.index( 1 : round( length( varsT.index ) / 2 ) ) );
%                     idx_Te = transpose( varsT.index( round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     data_Tr = transpose( actt( :, 1 : round( length( varsT.index ) / 2 ) ) );
%                     data_Te = transpose( actt( :, round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                     idx_out = predict( Mdl, data_Te );
%                     acc1 = idx_out == idx_Te;
% 
%                     idx_Tr = transpose( varsT.index( round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     idx_Te = transpose( varsT.index( 1 : round( length( varsT.index ) / 2 ) ) );
%                     data_Tr = transpose( actt( :, round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     data_Te = transpose( actt( :, 1 : round( length( varsT.index ) / 2 ) ) );
%                     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                     idx_out = predict( Mdl, data_Te );
%                     acc2 = idx_out == idx_Te;
% 
%                     acc = [ acc1; acc2 ];
%                     acc = reshape( acc, ( ( 2 * varsT.nBins ) * varsT.rep ), length( varsT.index ) / ( ( 2 * varsT.nBins ) * varsT.rep ) );
%                     acc_act{ m1, m2 }{ h, k } = mean( acc, 2, 'omitnan' );
% 
%                     % -----------------------------------------------------
% 
%                     act_pool = cell( 1, 2 * varsT.nBins );
%                     ct_pool = zeros( 1, 2 * varsT.nBins );
%                     for n = 1 : length( varsT.index ) / ( ( 2 * varsT.nBins ) * varsT.rep )
%                         idx_seq = varsT.index( 1, ( n - 1 ) * ( ( 2 * varsT.nBins ) * varsT.rep ) + 1 );
%                         ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%                         act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = actt( :, ( n - 1 ) * ( ( 2 * varsT.nBins ) * varsT.rep ) + [ 1 : ( ( 2 * varsT.nBins ) * varsT.rep ) ] );
%                     end
%                     for seq = 1 : 2 * varsT.nBins
%                         act_pool{ 2, seq } = median( act_pool{ 1, seq }, 3, 'omitnan' );
%                         act_pool{ 1, seq } = mean( act_pool{ 1, seq }, 3, 'omitnan' );
%                     end
%                     m_act{ m1, m2 }{ h, k } = act_pool;
% 
%                     % -----------------------------------------------------
% 
%                     for mm = 1 : 2
%                         mActs = [];
%                         for seq = 1 : 2 * varsT.nBins
%                             mActs = [ mActs, m_act{ m1, m2 }{ h, k }{ mm, seq } ];
%                         end
%                         [ ~, score, ~, ~, explained, ~ ] = pca( transpose( mActs ) );
%                         score = transpose( score );
%                         for seq = 1 : 2 * varsT.nBins
%                             proj_act{ m1, m2 }{ h, k }{ mm, seq } = score( 1 : 3, ( seq - 1 ) * ( 2 * varsT.nBins ) + [ 1 : 2 * varsT.nBins ] );
%                         end
%                     end
% 
%                     % -----------------------------------------------------
% 
%                 end
%             end
%         end
%     end
% end
% acc_act_regular_1 = acc_act;
% m_act_regular_1 = m_act;
% proj_act_regular_1 = proj_act;
% 
% % -------------------------------------------------------------------------
% 
% varss = vars_regular_2;
% acts = act_regular_2;
% acc_act = {};
% m_act = {};
% proj_act = {};
% for m1 = 1 : size( acts, 1 )
%     for m2 = 1 : size( acts, 2 )
%         vars = varss{ m1, m2 };
%         act = acts{ m1, m2 };
%         acth = HSM_split( vars, act );
%         for h = 1 : size( acth, 1 )
%             for k = 1 : size( acth, 2 )
%                 actt = acth{ h, k };
%                 if ~isempty( actt )
% 
%                     % -----------------------------------------------------
% 
%                     idx_Tr = transpose( varsT.index( 1 : round( length( varsT.index ) / 2 ) ) );
%                     idx_Te = transpose( varsT.index( round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     data_Tr = transpose( actt( :, 1 : round( length( varsT.index ) / 2 ) ) );
%                     data_Te = transpose( actt( :, round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                     idx_out = predict( Mdl, data_Te );
%                     acc1 = idx_out == idx_Te;
% 
%                     idx_Tr = transpose( varsT.index( round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     idx_Te = transpose( varsT.index( 1 : round( length( varsT.index ) / 2 ) ) );
%                     data_Tr = transpose( actt( :, round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     data_Te = transpose( actt( :, 1 : round( length( varsT.index ) / 2 ) ) );
%                     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                     idx_out = predict( Mdl, data_Te );
%                     acc2 = idx_out == idx_Te;
% 
%                     acc = [ acc1; acc2 ];
%                     acc = reshape( acc, ( ( 2 * varsT.nBins ) * varsT.rep ), length( varsT.index ) / ( ( 2 * varsT.nBins ) * varsT.rep ) );
%                     acc_act{ m1, m2 }{ h, k } = mean( acc, 2, 'omitnan' );
% 
%                     % -----------------------------------------------------
% 
%                     act_pool = cell( 1, 2 * varsT.nBins );
%                     ct_pool = zeros( 1, 2 * varsT.nBins );
%                     for n = 1 : length( varsT.index ) / ( ( 2 * varsT.nBins ) * varsT.rep )
%                         idx_seq = varsT.index( 1, ( n - 1 ) * ( ( 2 * varsT.nBins ) * varsT.rep ) + 1 );
%                         ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%                         act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = actt( :, ( n - 1 ) * ( ( 2 * varsT.nBins ) * varsT.rep ) + [ 1 : ( ( 2 * varsT.nBins ) * varsT.rep ) ] );
%                     end
%                     for seq = 1 : 2 * varsT.nBins
%                         act_pool{ 1, seq } = mean( act_pool{ 1, seq }, 3, 'omitnan' );
%                         act_pool{ 2, seq } = median( act_pool{ 1, seq }, 3, 'omitnan' );
%                     end
%                     m_act{ m1, m2 }{ h, k } = act_pool;
% 
%                     % -----------------------------------------------------
% 
%                     for mm = 1 : 2
%                         mActs = [];
%                         for seq = 1 : 2 * varsT.nBins
%                             mActs = [ mActs, m_act{ m1, m2 }{ h, k }{ mm, seq } ];
%                         end
%                         [ ~, score, ~, ~, explained, ~ ] = pca( transpose( mActs ) );
%                         score = transpose( score );
%                         for seq = 1 : 2 * varsT.nBins
%                             proj_act{ m1, m2 }{ h, k }{ mm, seq } = score( 1 : 3, ( seq - 1 ) * ( 2 * varsT.nBins ) + [ 1 : 2 * varsT.nBins ] );
%                         end
%                     end
% 
%                     % -----------------------------------------------------
% 
%                 end
%             end
%         end
%     end
% end
% acc_act_regular_2 = acc_act;
% m_act_regular_2 = m_act;
% proj_act_regular_2 = proj_act;
% 
% % -------------------------------------------------------------------------
% 
% varss = vars_regular_3;
% acts = act_regular_3;
% acc_act = {};
% m_act = {};
% proj_act = {};
% for m1 = 1 : size( acts, 1 )
%     for m2 = 1 : size( acts, 2 )
%         vars = varss{ m1, m2 };
%         act = acts{ m1, m2 };
%         acth = HSM_split( vars, act );
%         for h = 1 : size( acth, 1 )
%             for k = 1 : size( acth, 2 )
%                 actt = acth{ h, k };
%                 if ~isempty( actt )
% 
%                     % -----------------------------------------------------
% 
%                     idx_Tr = transpose( varsT.index( 1 : round( length( varsT.index ) / 2 ) ) );
%                     idx_Te = transpose( varsT.index( round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     data_Tr = transpose( actt( :, 1 : round( length( varsT.index ) / 2 ) ) );
%                     data_Te = transpose( actt( :, round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                     idx_out = predict( Mdl, data_Te );
%                     acc1 = idx_out == idx_Te;
% 
%                     idx_Tr = transpose( varsT.index( round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     idx_Te = transpose( varsT.index( 1 : round( length( varsT.index ) / 2 ) ) );
%                     data_Tr = transpose( actt( :, round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     data_Te = transpose( actt( :, 1 : round( length( varsT.index ) / 2 ) ) );
%                     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                     idx_out = predict( Mdl, data_Te );
%                     acc2 = idx_out == idx_Te;
% 
%                     acc = [ acc1; acc2 ];
%                     acc = reshape( acc, ( ( 2 * varsT.nBins ) * varsT.rep ), length( varsT.index ) / ( ( 2 * varsT.nBins ) * varsT.rep ) );
%                     acc_act{ m1, m2 }{ h, k } = mean( acc, 2, 'omitnan' );
% 
%                     % -----------------------------------------------------
% 
%                     act_pool = cell( 1, 2 * varsT.nBins );
%                     ct_pool = zeros( 1, 2 * varsT.nBins );
%                     for n = 1 : length( varsT.index ) / ( ( 2 * varsT.nBins ) * varsT.rep )
%                         idx_seq = varsT.index( 1, ( n - 1 ) * ( ( 2 * varsT.nBins ) * varsT.rep ) + 1 );
%                         ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%                         act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = actt( :, ( n - 1 ) * ( ( 2 * varsT.nBins ) * varsT.rep ) + [ 1 : ( ( 2 * varsT.nBins ) * varsT.rep ) ] );
%                     end
%                     for seq = 1 : 2 * varsT.nBins
%                         act_pool{ 2, seq } = median( act_pool{ 1, seq }, 3, 'omitnan' );
%                         act_pool{ 1, seq } = mean( act_pool{ 1, seq }, 3, 'omitnan' );
%                     end
%                     m_act{ m1, m2 }{ h, k } = act_pool;
% 
%                     % -----------------------------------------------------
% 
%                     for mm = 1 : 2
%                         mActs = [];
%                         for seq = 1 : 2 * varsT.nBins
%                             mActs = [ mActs, m_act{ m1, m2 }{ h, k }{ mm, seq } ];
%                         end
%                         [ ~, score, ~, ~, explained, ~ ] = pca( transpose( mActs ) );
%                         score = transpose( score );
%                         for seq = 1 : 2 * varsT.nBins
%                             proj_act{ m1, m2 }{ h, k }{ mm, seq } = score( 1 : 3, ( seq - 1 ) * ( 2 * varsT.nBins ) + [ 1 : 2 * varsT.nBins ] );
%                         end
%                     end
% 
%                     % -----------------------------------------------------
% 
%                 end
%             end
%         end
%     end
% end
% acc_act_regular_3 = acc_act;
% m_act_regular_3 = m_act;
% proj_act_regular_3 = proj_act;
% 
% % -------------------------------------------------------------------------
% 
% save( 'Storage_Toy_Dynamics_HSM_Eval_regular_1.mat', ...
%     'acc_data', 'm_data', 'proj_data', ...
%     'acc_act_regular_0', 'm_act_regular_0', 'proj_act_regular_0', ...
%     'acc_act_regular_1', 'm_act_regular_1', 'proj_act_regular_1', ...
%     'acc_act_regular_2', 'm_act_regular_2', 'proj_act_regular_2', ...
%     'acc_act_regular_3', 'm_act_regular_3', 'proj_act_regular_3', ...
%     '-v7.3' )
% 

%% Evaluate, Toy Dynamics for random-1-data
% 
% load( 'Storage_Toy_Dynamics_Data.mat' ) 
% load( 'Storage_Toy_Dynamics_HSM_Process_random_1.mat' )
% 
% % -------------------------------------------------------------------------
% 
% varsT = varsT_random;
% data = data_random;
% 
% % -------------------------------------------------------------------------
% 
% idx_Tr = transpose( varsT.index( 1 : round( length( varsT.index ) / 2 ) ) );
% idx_Te = transpose( varsT.index( round( length( varsT.index ) / 2 ) + 1 : end ) );
% data_Tr = transpose( data( :, 1 : round( length( varsT.index ) / 2 ) ) );
% data_Te = transpose( data( :, round( length( varsT.index ) / 2 ) + 1 : end ) );
% Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
% idx_out = predict( Mdl, data_Te );
% acc1 = idx_out == idx_Te;
% 
% idx_Tr = transpose( varsT.index( round( length( varsT.index ) / 2 ) + 1 : end ) );
% idx_Te = transpose( varsT.index( 1 : round( length( varsT.index ) / 2 ) ) );
% data_Tr = transpose( data( :, round( length( varsT.index ) / 2 ) + 1 : end ) );
% data_Te = transpose( data( :, 1 : round( length( varsT.index ) / 2 ) ) );
% Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
% idx_out = predict( Mdl, data_Te );
% acc2 = idx_out == idx_Te;
% 
% acc = [ acc1; acc2 ];
% acc = reshape( acc, ( ( 2 * varsT.nBins ) * varsT.rep ), length( varsT.index ) / ( ( 2 * varsT.nBins ) * varsT.rep ) );
% acc_data = mean( acc, 2, 'omitnan' );
% 
% % -------------------------------------------------------------------------
% 
% act_pool = cell( 1, 2 * varsT.nBins );
% ct_pool = zeros( 1, 2 * varsT.nBins );
% for n = 1 : length( varsT.index ) / ( ( 2 * varsT.nBins ) * varsT.rep )
%     idx_seq = varsT.index( 1, ( n - 1 ) * ( ( 2 * varsT.nBins ) * varsT.rep ) + 1 );
%     ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%     act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = data( :, ( n - 1 ) * ( ( 2 * varsT.nBins ) * varsT.rep ) + [ 1 : ( ( 2 * varsT.nBins ) * varsT.rep ) ] );
% end
% for seq = 1 : 2 * varsT.nBins
%     act_pool{ 2, seq } = median( act_pool{ 1, seq }, 3, 'omitnan' );
%     act_pool{ 1, seq } = mean( act_pool{ 1, seq }, 3, 'omitnan' );
% end; clear seq
% m_data = act_pool;
% 
% % -------------------------------------------------------------------------
% 
% proj_data = {};
% for mm = 1 : 2
%     mActs = [];
%     for seq = 1 : 2 * varsT.nBins
%         mActs = [ mActs, m_data{ mm, seq } ];
%     end
%     [ ~, score, ~, ~, explained, ~ ] = pca( transpose( mActs ) );
%     score = transpose( score );
%     for seq = 1 : 2 * varsT.nBins
%         proj_data{ mm, seq } = score( 1 : 3, ( seq - 1 ) * ( 2 * varsT.nBins ) + [ 1 : 2 * varsT.nBins ] );
%     end
% end
% 
% % -------------------------------------------------------------------------
% 
% varss = vars_random_0;
% acts = act_random_0;
% acc_act = {};
% m_act = {};
% proj_act = {};
% for m1 = 1 : size( acts, 1 )
%     for m2 = 1 : size( acts, 2 )
%         vars = varss{ m1, m2 };
%         act = acts{ m1, m2 };
%         acth = HSM_split( vars, act );
%         for h = 1 : size( acth, 1 )
%             for k = 1 : size( acth, 2 )
%                 actt = acth{ h, k };
%                 if ~isempty( actt )
% 
%                     % -----------------------------------------------------
% 
%                     idx_Tr = transpose( varsT.index( 1 : round( length( varsT.index ) / 2 ) ) );
%                     idx_Te = transpose( varsT.index( round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     data_Tr = transpose( actt( :, 1 : round( length( varsT.index ) / 2 ) ) );
%                     data_Te = transpose( actt( :, round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                     idx_out = predict( Mdl, data_Te );
%                     acc1 = idx_out == idx_Te;
% 
%                     idx_Tr = transpose( varsT.index( round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     idx_Te = transpose( varsT.index( 1 : round( length( varsT.index ) / 2 ) ) );
%                     data_Tr = transpose( actt( :, round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     data_Te = transpose( actt( :, 1 : round( length( varsT.index ) / 2 ) ) );
%                     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                     idx_out = predict( Mdl, data_Te );
%                     acc2 = idx_out == idx_Te;
% 
%                     acc = [ acc1; acc2 ];
%                     acc = reshape( acc, ( ( 2 * varsT.nBins ) * varsT.rep ), length( varsT.index ) / ( ( 2 * varsT.nBins ) * varsT.rep ) );
%                     acc_act{ m1, m2 }{ h, k } = mean( acc, 2, 'omitnan' );
% 
%                     % -----------------------------------------------------
% 
%                     act_pool = cell( 1, 2 * varsT.nBins );
%                     ct_pool = zeros( 1, 2 * varsT.nBins );
%                     for n = 1 : length( varsT.index ) / ( ( 2 * varsT.nBins ) * varsT.rep )
%                         idx_seq = varsT.index( 1, ( n - 1 ) * ( ( 2 * varsT.nBins ) * varsT.rep ) + 1 );
%                         ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%                         act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = actt( :, ( n - 1 ) * ( ( 2 * varsT.nBins ) * varsT.rep ) + [ 1 : ( ( 2 * varsT.nBins ) * varsT.rep ) ] );
%                     end
%                     for seq = 1 : 2 * varsT.nBins
%                         act_pool{ 2, seq } = median( act_pool{ 1, seq }, 3, 'omitnan' );
%                         act_pool{ 1, seq } = mean( act_pool{ 1, seq }, 3, 'omitnan' );
%                     end
%                     m_act{ m1, m2 }{ h, k } = act_pool;
% 
%                     % -----------------------------------------------------
% 
%                     for mm = 1 : 2
%                         mActs = [];
%                         for seq = 1 : 2 * varsT.nBins
%                             mActs = [ mActs, m_act{ m1, m2 }{ h, k }{ mm, seq } ];
%                         end
%                         [ ~, score, ~, ~, explained, ~ ] = pca( transpose( mActs ) );
%                         score = transpose( score );
%                         for seq = 1 : 2 * varsT.nBins
%                             proj_act{ m1, m2 }{ h, k }{ mm, seq } = score( 1 : 3, ( seq - 1 ) * ( 2 * varsT.nBins ) + [ 1 : 2 * varsT.nBins ] );
%                         end
%                     end
% 
%                     % -----------------------------------------------------
% 
%                 end
%             end
%         end
%     end
% end
% acc_act_random_0 = acc_act;
% m_act_random_0 = m_act;
% proj_act_random_0 = proj_act;
% 
% % -------------------------------------------------------------------------
% 
% varss = vars_random_1;
% acts = act_random_1;
% acc_act = {};
% m_act = {};
% proj_act = {};
% for m1 = 1 : size( acts, 1 )
%     for m2 = 1 : size( acts, 2 )
%         vars = varss{ m1, m2 };
%         act = acts{ m1, m2 };
%         acth = HSM_split( vars, act );
%         for h = 1 : size( acth, 1 )
%             for k = 1 : size( acth, 2 )
%                 actt = acth{ h, k };
%                 if ~isempty( actt )
% 
%                     % -----------------------------------------------------
% 
%                     idx_Tr = transpose( varsT.index( 1 : round( length( varsT.index ) / 2 ) ) );
%                     idx_Te = transpose( varsT.index( round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     data_Tr = transpose( actt( :, 1 : round( length( varsT.index ) / 2 ) ) );
%                     data_Te = transpose( actt( :, round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                     idx_out = predict( Mdl, data_Te );
%                     acc1 = idx_out == idx_Te;
% 
%                     idx_Tr = transpose( varsT.index( round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     idx_Te = transpose( varsT.index( 1 : round( length( varsT.index ) / 2 ) ) );
%                     data_Tr = transpose( actt( :, round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     data_Te = transpose( actt( :, 1 : round( length( varsT.index ) / 2 ) ) );
%                     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                     idx_out = predict( Mdl, data_Te );
%                     acc2 = idx_out == idx_Te;
% 
%                     acc = [ acc1; acc2 ];
%                     acc = reshape( acc, ( ( 2 * varsT.nBins ) * varsT.rep ), length( varsT.index ) / ( ( 2 * varsT.nBins ) * varsT.rep ) );
%                     acc_act{ m1, m2 }{ h, k } = mean( acc, 2, 'omitnan' );
% 
%                     % -----------------------------------------------------
% 
%                     act_pool = cell( 1, 2 * varsT.nBins );
%                     ct_pool = zeros( 1, 2 * varsT.nBins );
%                     for n = 1 : length( varsT.index ) / ( ( 2 * varsT.nBins ) * varsT.rep )
%                         idx_seq = varsT.index( 1, ( n - 1 ) * ( ( 2 * varsT.nBins ) * varsT.rep ) + 1 );
%                         ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%                         act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = actt( :, ( n - 1 ) * ( ( 2 * varsT.nBins ) * varsT.rep ) + [ 1 : ( ( 2 * varsT.nBins ) * varsT.rep ) ] );
%                     end
%                     for seq = 1 : 2 * varsT.nBins
%                         act_pool{ 2, seq } = median( act_pool{ 1, seq }, 3, 'omitnan' );
%                         act_pool{ 1, seq } = mean( act_pool{ 1, seq }, 3, 'omitnan' );
%                     end
%                     m_act{ m1, m2 }{ h, k } = act_pool;
% 
%                     % -----------------------------------------------------
% 
%                     for mm = 1 : 2
%                         mActs = [];
%                         for seq = 1 : 2 * varsT.nBins
%                             mActs = [ mActs, m_act{ m1, m2 }{ h, k }{ mm, seq } ];
%                         end
%                         [ ~, score, ~, ~, explained, ~ ] = pca( transpose( mActs ) );
%                         score = transpose( score );
%                         for seq = 1 : 2 * varsT.nBins
%                             proj_act{ m1, m2 }{ h, k }{ mm, seq } = score( 1 : 3, ( seq - 1 ) * ( 2 * varsT.nBins ) + [ 1 : 2 * varsT.nBins ] );
%                         end
%                     end
% 
%                     % -----------------------------------------------------
% 
%                 end
%             end
%         end
%     end
% end
% acc_act_random_1 = acc_act;
% m_act_random_1 = m_act;
% proj_act_random_1 = proj_act;
% 
% % -------------------------------------------------------------------------
% 
% varss = vars_random_2;
% acts = act_random_2;
% acc_act = {};
% m_act = {};
% proj_act = {};
% for m1 = 1 : size( acts, 1 )
%     for m2 = 1 : size( acts, 2 )
%         vars = varss{ m1, m2 };
%         act = acts{ m1, m2 };
%         acth = HSM_split( vars, act );
%         for h = 1 : size( acth, 1 )
%             for k = 1 : size( acth, 2 )
%                 actt = acth{ h, k };
%                 if ~isempty( actt )
% 
%                     % -----------------------------------------------------
% 
%                     idx_Tr = transpose( varsT.index( 1 : round( length( varsT.index ) / 2 ) ) );
%                     idx_Te = transpose( varsT.index( round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     data_Tr = transpose( actt( :, 1 : round( length( varsT.index ) / 2 ) ) );
%                     data_Te = transpose( actt( :, round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                     idx_out = predict( Mdl, data_Te );
%                     acc1 = idx_out == idx_Te;
% 
%                     idx_Tr = transpose( varsT.index( round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     idx_Te = transpose( varsT.index( 1 : round( length( varsT.index ) / 2 ) ) );
%                     data_Tr = transpose( actt( :, round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     data_Te = transpose( actt( :, 1 : round( length( varsT.index ) / 2 ) ) );
%                     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                     idx_out = predict( Mdl, data_Te );
%                     acc2 = idx_out == idx_Te;
% 
%                     acc = [ acc1; acc2 ];
%                     acc = reshape( acc, ( ( 2 * varsT.nBins ) * varsT.rep ), length( varsT.index ) / ( ( 2 * varsT.nBins ) * varsT.rep ) );
%                     acc_act{ m1, m2 }{ h, k } = mean( acc, 2, 'omitnan' );
% 
%                     % -----------------------------------------------------
% 
%                     act_pool = cell( 1, 2 * varsT.nBins );
%                     ct_pool = zeros( 1, 2 * varsT.nBins );
%                     for n = 1 : length( varsT.index ) / ( ( 2 * varsT.nBins ) * varsT.rep )
%                         idx_seq = varsT.index( 1, ( n - 1 ) * ( ( 2 * varsT.nBins ) * varsT.rep ) + 1 );
%                         ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%                         act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = actt( :, ( n - 1 ) * ( ( 2 * varsT.nBins ) * varsT.rep ) + [ 1 : ( ( 2 * varsT.nBins ) * varsT.rep ) ] );
%                     end
%                     for seq = 1 : 2 * varsT.nBins
%                         act_pool{ 1, seq } = mean( act_pool{ 1, seq }, 3, 'omitnan' );
%                         act_pool{ 2, seq } = median( act_pool{ 1, seq }, 3, 'omitnan' );
%                     end
%                     m_act{ m1, m2 }{ h, k } = act_pool;
% 
%                     % -----------------------------------------------------
% 
%                     for mm = 1 : 2
%                         mActs = [];
%                         for seq = 1 : 2 * varsT.nBins
%                             mActs = [ mActs, m_act{ m1, m2 }{ h, k }{ mm, seq } ];
%                         end
%                         [ ~, score, ~, ~, explained, ~ ] = pca( transpose( mActs ) );
%                         score = transpose( score );
%                         for seq = 1 : 2 * varsT.nBins
%                             proj_act{ m1, m2 }{ h, k }{ mm, seq } = score( 1 : 3, ( seq - 1 ) * ( 2 * varsT.nBins ) + [ 1 : 2 * varsT.nBins ] );
%                         end
%                     end
% 
%                     % -----------------------------------------------------
% 
%                 end
%             end
%         end
%     end
% end
% acc_act_random_2 = acc_act;
% m_act_random_2 = m_act;
% proj_act_random_2 = proj_act;
% 
% % -------------------------------------------------------------------------
% 
% varss = vars_random_3;
% acts = act_random_3;
% acc_act = {};
% m_act = {};
% proj_act = {};
% for m1 = 1 : size( acts, 1 )
%     for m2 = 1 : size( acts, 2 )
%         vars = varss{ m1, m2 };
%         act = acts{ m1, m2 };
%         acth = HSM_split( vars, act );
%         for h = 1 : size( acth, 1 )
%             for k = 1 : size( acth, 2 )
%                 actt = acth{ h, k };
%                 if ~isempty( actt )
% 
%                     % -----------------------------------------------------
% 
%                     idx_Tr = transpose( varsT.index( 1 : round( length( varsT.index ) / 2 ) ) );
%                     idx_Te = transpose( varsT.index( round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     data_Tr = transpose( actt( :, 1 : round( length( varsT.index ) / 2 ) ) );
%                     data_Te = transpose( actt( :, round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                     idx_out = predict( Mdl, data_Te );
%                     acc1 = idx_out == idx_Te;
% 
%                     idx_Tr = transpose( varsT.index( round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     idx_Te = transpose( varsT.index( 1 : round( length( varsT.index ) / 2 ) ) );
%                     data_Tr = transpose( actt( :, round( length( varsT.index ) / 2 ) + 1 : end ) );
%                     data_Te = transpose( actt( :, 1 : round( length( varsT.index ) / 2 ) ) );
%                     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                     idx_out = predict( Mdl, data_Te );
%                     acc2 = idx_out == idx_Te;
% 
%                     acc = [ acc1; acc2 ];
%                     acc = reshape( acc, ( ( 2 * varsT.nBins ) * varsT.rep ), length( varsT.index ) / ( ( 2 * varsT.nBins ) * varsT.rep ) );
%                     acc_act{ m1, m2 }{ h, k } = mean( acc, 2, 'omitnan' );
% 
%                     % -----------------------------------------------------
% 
%                     act_pool = cell( 1, 2 * varsT.nBins );
%                     ct_pool = zeros( 1, 2 * varsT.nBins );
%                     for n = 1 : length( varsT.index ) / ( ( 2 * varsT.nBins ) * varsT.rep )
%                         idx_seq = varsT.index( 1, ( n - 1 ) * ( ( 2 * varsT.nBins ) * varsT.rep ) + 1 );
%                         ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%                         act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = actt( :, ( n - 1 ) * ( ( 2 * varsT.nBins ) * varsT.rep ) + [ 1 : ( ( 2 * varsT.nBins ) * varsT.rep ) ] );
%                     end
%                     for seq = 1 : 2 * varsT.nBins
%                         act_pool{ 2, seq } = median( act_pool{ 1, seq }, 3, 'omitnan' );
%                         act_pool{ 1, seq } = mean( act_pool{ 1, seq }, 3, 'omitnan' );
%                     end
%                     m_act{ m1, m2 }{ h, k } = act_pool;
% 
%                     % -----------------------------------------------------
% 
%                     for mm = 1 : 2
%                         mActs = [];
%                         for seq = 1 : 2 * varsT.nBins
%                             mActs = [ mActs, m_act{ m1, m2 }{ h, k }{ mm, seq } ];
%                         end
%                         [ ~, score, ~, ~, explained, ~ ] = pca( transpose( mActs ) );
%                         score = transpose( score );
%                         for seq = 1 : 2 * varsT.nBins
%                             proj_act{ m1, m2 }{ h, k }{ mm, seq } = score( 1 : 3, ( seq - 1 ) * ( 2 * varsT.nBins ) + [ 1 : 2 * varsT.nBins ] );
%                         end
%                     end
% 
%                     % -----------------------------------------------------
% 
%                 end
%             end
%         end
%     end
% end
% acc_act_random_3 = acc_act;
% m_act_random_3 = m_act;
% proj_act_random_3 = proj_act;
% 
% % -------------------------------------------------------------------------
% 
% save( 'Storage_Toy_Dynamics_HSM_Eval_random_1.mat', ...
%     'acc_data', 'm_data', 'proj_data', ...
%     'acc_act_random_0', 'm_act_random_0', 'proj_act_random_0', ...
%     'acc_act_random_1', 'm_act_random_1', 'proj_act_random_1', ...
%     'acc_act_random_2', 'm_act_random_2', 'proj_act_random_2', ...
%     'acc_act_random_3', 'm_act_random_3', 'proj_act_random_3', ...
%     '-v7.3' )
% 













































%% Example
% 
% varsT = struct;
% 
% varsT.nBins = 8;
% varsT.std = 0.5;
% varsT.rep = 1;
% varsT.iter = 4;
% varsT.order = 'regular';% 'regular' or 'random'
% 
% varsT = TD_gen( varsT );
% 
% nBins = 20;
% data = varsT.data;
% edges = SD_getEdges( data, nBins );
% data = SD_getStates( data, edges );
% data = data ./ nBins;
% 
% vars = struct;
% 
% vars.N_inputs = [ size( data, 1 ) ];% numbers of input units, (1) X (N), where N represent the number of modality.
% 
% vars = HSM_defaultStr( vars );
% 
% vars = HSM_initialize( vars );
% 
% % figure; imagesc(vars.w1); colorbar
% % figure; imagesc(vars.w2); colorbar
% 
% vars = HSM_defaultAct( vars );
% vars.learning = 'on';% 'on', 'off', or 'assign'.
% 
% % tic
% % [ vars, act ] = HSM_process( vars, data );
% % toc
% tic
% [ vars, act ] = HSM_process_GPU( vars, data );
% % [ vars, act ] = woM_process_GPU( vars, data );
% toc
% 
% figure; imagesc(vars.w1); colorbar
% figure; imagesc(vars.w2); colorbar
% figure; imagesc(act); colorbar
% 
% acth = HSM_split( vars, act );
% 

%%
%
% N_unit = 100;
% N_hierarchy = 20;
%
% z = [];
% for iter = 1 : 10000
%
%     x0 = rand( N_unit, 1 );
%     x0 = x0 / mean( x0, 1, 'omitnan' );
%     x = x0;
%     % figure; hold on; plot( x0, 'k' )
%
%     % a = 2;
%     a = max( x );
%     % a = min( x );
%     % a = median( x );
%     a = log( a + 1 );
%
%     y = x;
%     y = log( y );
%     y = y - mean( y, 'omitnan' );
%     b = mean( abs( y ), 1, 'omitnan' );
%     y = ( a / b ) * y;
%     y = exp( y );
%     y = y / mean( y, 1, 'omitnan' );
%     x = y;
%     x1 = x;
%     % plot( x1, 'r' )
%
%     z( 1, iter ) = [ max( x1 ) ];
%     % z( 1, iter ) = [ min( x1 ) ];
%     % z( 1, iter ) = [ median( x1 ) ];
%
%     for hier = 2 : N_hierarchy
%
%         a = max( x );
%         % a = min( x );
%         % a = median( x );
%         a = log( a + 1 );
%
%         x0 = rand( N_unit, 1 );
%         x0 = x0 / mean( x0, 1, 'omitnan' );
%         x = x0;
%         % figure; hold on; plot( x0, 'k' )
%
%         y = x;
%         y = log( y );
%         y = y - mean( y, 'omitnan' );
%         b = mean( abs( y ), 1, 'omitnan' );
%         y = ( a / b ) * y;
%         y = exp( y );
%         y = y / mean( y, 1, 'omitnan' );
%         x = y;
%         x2 = x;
%         % plot( x2, '--g' )
%
%         z( hier, iter ) = [ max( x2 ) ];
%         % z( hier, iter ) = [ min( x2 ) ];
%         % z( hier, iter ) = [ median( x2 ) ];
%
%     end; clear hier
%
% end; clear tier
%
% z_stat = [];
% z_stat( :, 1 ) = mean( z, 2 );
% z_stat( :, 2 ) = std( z, 0, 2 );
%
% figure
% errorbar( [ 1 : N_hierarchy ], z_stat( :, 1 ), z_stat( :, 2 ) )
%
