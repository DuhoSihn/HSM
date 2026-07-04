% Process_Hierarchy_of_Supported_Modules
% TW_EEG_Parkinson
clear; close all; clc



%% Make, Data for EEG_Parkinson
% 
% load( 'chanloc.mat' )
% 
% flist = dir( 'CSD_*.mat' );
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn ).name;
% 
%     load( fname )
% 
%     fsss = 10;% Hz
% 
%     data_1 = data_D;
%     data_2 = data_T;
%     data_3 = data_A;
%     data_4 = data_B;
%     idx_realign = round( linspace( 1, size( data_1, 2 ), round( ( fsss / fss ) * size( data_1, 2 ) ) ) );
%     data_1 = double( data_1( :, idx_realign ) );
%     data_2 = double( data_2( :, idx_realign ) );
%     data_3 = double( data_3( :, idx_realign ) );
%     data_4 = double( data_4( :, idx_realign ) );
% 
%     [ ~, loc ] = min( abs( bsxfun( @minus, event( 1, : ), transpose( idx_realign ) ) ), [], 1 );
%     event( 1, : ) = loc;
%     clear idx_realign loc
% 
%     LPG_1 = getLPG( data_1, chanloc3D, 8 );
%     LPG_2 = getLPG( data_2, chanloc3D, 8 );
%     LPG_3 = getLPG( data_3, chanloc3D, 8 );
%     LPG_4 = getLPG( data_4, chanloc3D, 8 );
% 
%     nClusters = 2;
% 
%     centerClusters_1 = getCentersLPG( LPG_1, nClusters );
%     centerClusters_2 = getCentersLPG( LPG_2, nClusters );
%     centerClusters_3 = getCentersLPG( LPG_3, nClusters );
%     centerClusters_4 = getCentersLPG( LPG_4, nClusters );
% 
%     TW_1 = reshape( sum( permute( LPG_1, [ 1, 3, 4, 2 ] ) .* centerClusters_1, 2, 'omitnan' ), [ size( data_1, 1 ) * nClusters, size( data_1, 2 ) ] );
%     TW_2 = reshape( sum( permute( LPG_2, [ 1, 3, 4, 2 ] ) .* centerClusters_2, 2, 'omitnan' ), [ size( data_2, 1 ) * nClusters, size( data_2, 2 ) ] );
%     TW_3 = reshape( sum( permute( LPG_3, [ 1, 3, 4, 2 ] ) .* centerClusters_3, 2, 'omitnan' ), [ size( data_3, 1 ) * nClusters, size( data_3, 2 ) ] );
%     TW_4 = reshape( sum( permute( LPG_4, [ 1, 3, 4, 2 ] ) .* centerClusters_4, 2, 'omitnan' ), [ size( data_4, 1 ) * nClusters, size( data_4, 2 ) ] );
% 
%     data_1 = TW_1;
%     data_2 = TW_2;
%     data_3 = TW_3;
%     data_4 = TW_4;
% 
%     clear LPG_1 LPG_2 LPG_3 LPG_4 nClusters centerClusters_1 centerClusters_2 centerClusters_3 centerClusters_4 TW_1 TW_2 TW_3 TW_4
% 
%     nBins = 20;
% 
%     data = data_1;
%     edges = SD_getEdges( data, nBins );
%     data = SD_getStates( data, edges );
%     data = data ./ nBins;
%     data_1 = data;
% 
%     data = data_2;
%     edges = SD_getEdges( data, nBins );
%     data = SD_getStates( data, edges );
%     data = data ./ nBins;
%     data_2 = data;
% 
%     data = data_3;
%     edges = SD_getEdges( data, nBins );
%     data = SD_getStates( data, edges );
%     data = data ./ nBins;
%     data_3 = data;
% 
%     data = data_4;
%     edges = SD_getEdges( data, nBins );
%     data = SD_getStates( data, edges );
%     data = data ./ nBins;
%     data_4 = data;
% 
%     % -------------------------------------------------------------------------
% 
%     save( [ 'Storage_TW_EEG_Parkinson_Data', fname( 4 : end ) ], ...
%         'data_1', 'data_2', 'data_3', 'data_4', 'event', ...
%         '-v7.3' )
%     clear data_1 data_2 data_3 data_4 event
%     clear fsss nBins data edges
%     clear fs fss data_D data_T data_A data_B data_TA
%     clear fname
% 
%     disp( [ 'Data: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
% 
% end; clear fn
% 
% clear flist
% 

%% Generate, initial HSM for EEG Parkinson
% 
% flist = dir( 'Storage_TW_EEG_Parkinson_Data*.mat' );
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     % -------------------------------------------------------------------------
% 
%     vars = struct;
%     vars.N_inputs = [ size( data_1, 1 ) ];% numbers of input units, (1) X (N), where N represent the number of modality.
%     vars = HSM_defaultStr( vars );
%     vars = HSM_initialize( vars );
% 
%     vars_11 = vars;
% 
%     % -------------------------------------------------------------------------
% 
%     vars = struct;
%     vars.N_inputs = [ size( data_2, 1 ) ];% numbers of input units, (1) X (N), where N represent the number of modality.
%     vars = HSM_defaultStr( vars );
%     vars = HSM_initialize( vars );
% 
%     vars_12 = vars;
% 
%     % -------------------------------------------------------------------------
% 
%     vars = struct;
%     vars.N_inputs = [ size( data_3, 1 ) ];% numbers of input units, (1) X (N), where N represent the number of modality.
%     vars = HSM_defaultStr( vars );
%     vars = HSM_initialize( vars );
% 
%     vars_13 = vars;
% 
%     % -------------------------------------------------------------------------
% 
%     vars = struct;
%     vars.N_inputs = [ size( data_4, 1 ) ];% numbers of input units, (1) X (N), where N represent the number of modality.
%     vars = HSM_defaultStr( vars );
%     vars = HSM_initialize( vars );
% 
%     vars_14 = vars;
% 
%     % -------------------------------------------------------------------------
% 
%     save( [ 'Storage_TW_EEG_Parkinson_HSM_Initial', fname( 30 : end ) ], ...
%         'vars_11', 'vars_12', 'vars_13', 'vars_14', ...
%         '-v7.3' )
%     clear vars_11 vars_12 vars_13 vars_14
%     clear vars
%     clear event data_1 data_2 data_3 data_4
%     clear fname
% 
%     disp( [ 'HSM Initial: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
% 
% end; clear fn
% 
% clear flist
% 

%% Process, EEG Parkinson for 1-data
% 
% flist = dir( 'Storage_TW_EEG_Parkinson_Data*.mat' );
% flist0 = dir( 'Storage_TW_EEG_Parkinson_HSM_Initial*.mat' );
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
%     fname0 = flist0( fn, 1 ).name;
% 
%     load( fname )
%     load( fname0 )
% 
%     % -------------------------------------------------------------------------
% 
%     vars = vars_11;
%     vars = HSM_defaultAct( vars );
% 
%     acth_31 = {};
% 
%     vars.learning = 'off';% 'on', 'off', or 'assign'.
%     [ vars, act ] = HSM_process_GPU( vars, [ data_1 ] );
% 
%     acth = HSM_split( vars, act );
%     acth_31{ 1, 1 } = acth;
% 
%     % -------------------------------------------------------------------------
% 
%     for iter_out = 1 : 1
% 
%         vars.learning = 'on';% 'on', 'off', or 'assign'.
%         for iter_in = 1 : 5 * 3
%             [ vars, ~ ] = HSM_process_GPU( vars, [ data_1 ] );
%         end
% 
%         vars.learning = 'off';% 'on', 'off', or 'assign'.
%         [ vars, act ] = HSM_process_GPU( vars, [ data_1 ] );
% 
%         acth = HSM_split( vars, act );
%         acth_31{ 1 + iter_out, 1 } = acth;
% 
%     end
% 
%     % -------------------------------------------------------------------------
% 
%     vars = vars_12;
%     vars = HSM_defaultAct( vars );
% 
%     acth_32 = {};
% 
%     vars.learning = 'off';% 'on', 'off', or 'assign'.
%     [ vars, act ] = HSM_process_GPU( vars, [ data_2 ] );
% 
%     acth = HSM_split( vars, act );
%     acth_32{ 1, 1 } = acth;
% 
%     % -------------------------------------------------------------------------
% 
%     for iter_out = 1 : 1
% 
%         vars.learning = 'on';% 'on', 'off', or 'assign'.
%         for iter_in = 1 : 5 * 3
%             [ vars, ~ ] = HSM_process_GPU( vars, [ data_2 ] );
%         end
% 
%         vars.learning = 'off';% 'on', 'off', or 'assign'.
%         [ vars, act ] = HSM_process_GPU( vars, [ data_2 ] );
% 
%         acth = HSM_split( vars, act );
%         acth_32{ 1 + iter_out, 1 } = acth;
% 
%     end
% 
%     % -------------------------------------------------------------------------
% 
%     vars = vars_13;
%     vars = HSM_defaultAct( vars );
% 
%     acth_33 = {};
% 
%     vars.learning = 'off';% 'on', 'off', or 'assign'.
%     [ vars, act ] = HSM_process_GPU( vars, [ data_3 ] );
% 
%     acth = HSM_split( vars, act );
%     acth_33{ 1, 1 } = acth;
% 
%     % -------------------------------------------------------------------------
% 
%     for iter_out = 1 : 1
% 
%         vars.learning = 'on';% 'on', 'off', or 'assign'.
%         for iter_in = 1 : 5 * 3
%             [ vars, ~ ] = HSM_process_GPU( vars, [ data_3 ] );
%         end
% 
%         vars.learning = 'off';% 'on', 'off', or 'assign'.
%         [ vars, act ] = HSM_process_GPU( vars, [ data_3 ] );
% 
%         acth = HSM_split( vars, act );
%         acth_33{ 1 + iter_out, 1 } = acth;
% 
%     end
% 
%     % -------------------------------------------------------------------------
% 
%     vars = vars_14;
%     vars = HSM_defaultAct( vars );
% 
%     acth_34 = {};
% 
%     vars.learning = 'off';% 'on', 'off', or 'assign'.
%     [ vars, act ] = HSM_process_GPU( vars, [ data_4 ] );
% 
%     acth = HSM_split( vars, act );
%     acth_34{ 1, 1 } = acth;
% 
%     % -------------------------------------------------------------------------
% 
%     for iter_out = 1 : 1
% 
%         vars.learning = 'on';% 'on', 'off', or 'assign'.
%         for iter_in = 1 : 5 * 3
%             [ vars, ~ ] = HSM_process_GPU( vars, [ data_4 ] );
%         end
% 
%         vars.learning = 'off';% 'on', 'off', or 'assign'.
%         [ vars, act ] = HSM_process_GPU( vars, [ data_4 ] );
% 
%         acth = HSM_split( vars, act );
%         acth_34{ 1 + iter_out, 1 } = acth;
% 
%     end
% 
%     save( [ 'Storage_TW_EEG_Parkinson_HSM_Process_1', fname( 30 : end ) ], ...
%         'acth_31', ...
%         'acth_32', ...
%         'acth_33', ...
%         'acth_34', ...
%         '-v7.3' )
% 
%     clear acth_31 acth_32 acth_33 acth_34
%     clear vars act acth iter_out iter_in
%     clear vars_11 vars_12 vars_13 vars_14
%     clear event data_1 data_2 data_3 data_4
%     clear fname fname0
% 
%     disp( [ 'HSM_Process 1: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
% 
% end; clear fn
% 
% clear flist flist0
% 

%% Evaluate, EEG Parkinson for 0-data
% 
% flist = dir( 'Storage_TW_EEG_Parkinson_Data*.mat' );
% flist0 = dir( 'Storage_TW_EEG_Parkinson_HSM_Process_1*.mat' );
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
%     fname0 = flist0( fn, 1 ).name;
% 
%     load( fname )
%     load( fname0 )
% 
%     % -------------------------------------------------------------------------
% 
%     learning_assign = zeros( 1, size( data_1, 2 ) );
%     for tr = 1 : size( event, 2 )
%         if event( 1, tr ) + ( -2 ) >= 1 && event( 1, tr ) + ( 10 ) <= size( learning_assign, 2 )
%             learning_assign( event( 1, tr ) + [ -2 : 10 ] ) = event( 2, tr );
%         end
%     end; clear tr
%     timeDomain = [ -2 : 10 ];
% 
%     % -------------------------------------------------------------------------
% 
%     t_learning_assign = learning_assign;
%     t_act = data_1;
%     t_act = t_act( :, learning_assign > 0 );
%     t_learning_assign = t_learning_assign( 1, learning_assign > 0 );
%     t_training = timeDomain >= -2 & timeDomain <= 10;
%     t_training = repmat( t_training, [ 1, length( t_learning_assign ) / length( timeDomain ) ] );
%     tt_act = t_act( :, t_training );
%     tt_learning_assign = t_learning_assign( 1, t_training );
% 
%     idx_Tr = transpose( tt_learning_assign( 1 : round( length( tt_learning_assign ) / 2 ) ) );
%     idx_Te = transpose( t_learning_assign( round( length( t_learning_assign ) / 2 ) + 1 : end ) );
%     data_Tr = transpose( tt_act( :, 1 : round( length( tt_learning_assign ) / 2 ) ) );
%     data_Te = transpose( t_act( :, round( length( t_learning_assign ) / 2 ) + 1 : end ) );
%     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%     idx_out = predict( Mdl, data_Te );
%     acc1 = idx_out == idx_Te;
% 
%     idx_Tr = transpose( tt_learning_assign( round( length( tt_learning_assign ) / 2 ) + 1 : end ) );
%     idx_Te = transpose( t_learning_assign( 1 : round( length( t_learning_assign ) / 2 ) ) );
%     data_Tr = transpose( tt_act( :, round( length( tt_learning_assign ) / 2 ) + 1 : end ) );
%     data_Te = transpose( t_act( :, 1 : round( length( t_learning_assign ) / 2 ) ) );
%     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%     idx_out = predict( Mdl, data_Te );
%     acc2 = idx_out == idx_Te;
% 
%     acc = [ acc2; acc1 ];
%     acc = reshape( acc, [ length( timeDomain ), length( acc ) / length( timeDomain ) ] );
%     acc_data1 = mean( acc, 2, 'omitnan' );
%     clear t_training tt_act tt_learning_assign
%     clear idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc1 acc2 acc
% 
%     % -------------------------------------------------------------------------
% 
%     for beh = 1 : 3
%         for iter = 1 : 30
%             idxBehavior = find( learning_assign == beh );
%             idxRandom = randperm( size( data_1, 2 ), length( idxBehavior ) );
%             idxBehavior = idxBehavior( randperm( length( idxBehavior ) ) );
%             idxRandom = idxRandom( randperm( length( idxRandom ) ) );
%             idxBehavior_Tr = idxBehavior( 1 : round( length( idxBehavior ) / 2 ) );
%             idxBehavior_Te = idxBehavior( ( round( length( idxBehavior ) / 2 ) + 1 : end ) );
%             idxRandom_Tr = idxRandom( 1 : round( length( idxRandom ) / 2 ) );
%             idxRandom_Te = idxRandom( ( round( length( idxRandom ) / 2 ) + 1 : end ) );
% 
%             idx_Tr = [ 1 * ones( length( idxBehavior_Tr ), 1 ); 2 * ones( length( idxRandom_Tr ), 1 ) ];
%             idx_Te = [ 1 * ones( length( idxBehavior_Te ), 1 ); 2 * ones( length( idxRandom_Te ), 1 ) ];
%             data_Tr = transpose( data_1( :, [ idxBehavior_Tr, idxRandom_Tr ] ) );
%             data_Te = transpose( data_1( :, [ idxBehavior_Te, idxRandom_Te ] ) );
%             Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%             idx_out = predict( Mdl, data_Te );
%             acc = idx_out == idx_Te;
%             acce_data1( beh, iter ) = mean( acc, 1, 'omitnan' );
%         end
%     end
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
% 
%     % -------------------------------------------------------------------------
% 
%     act_pool = cell( 1, 3 );
%     ct_pool = zeros( 1, 3 );
%     for n = 1 : length( t_learning_assign ) / length( timeDomain )
%         idx_seq = t_learning_assign( 1, ( n - 1 ) * length( timeDomain ) + 1 );
%         ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%         act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = t_act( :, ( n - 1 ) * length( timeDomain ) + [ 1 : length( timeDomain ) ] );
%     end
%     for seq = 1 : 3
%         act_pool{ 2, seq } = median( act_pool{ 1, seq }, 3, 'omitnan' );
%         act_pool{ 1, seq } = mean( act_pool{ 1, seq }, 3, 'omitnan' );
%     end
%     m_data1 = act_pool;
%     clear act_pool ct_pool n idx_seq seq t_learning_assign t_act
% 
%     % -------------------------------------------------------------------------
% 
%     acths = acth_31;
%     acc_act = {};
%     acce_act = {};
%     m_act = {};
%     for m1 = 1 : size( acths, 1 )
%         for m2 = 1 : size( acths, 2 )
%             acth = acths{ m1, m2 };
%             for h = 1 : size( acth, 1 )
%                 for k = 1 : size( acth, 2 )
%                     actt = acth{ h, k };
%                     if ~isempty( actt )
% 
%                         % -----------------------------------------------------
% 
%                         t_learning_assign = learning_assign;
%                         t_act = actt;
%                         t_act = t_act( :, learning_assign > 0 );
%                         t_learning_assign = t_learning_assign( 1, learning_assign > 0 );
%                         t_training = timeDomain >= -2 & timeDomain <= 10;
%                         t_training = repmat( t_training, [ 1, length( t_learning_assign ) / length( timeDomain ) ] );
%                         tt_act = t_act( :, t_training );
%                         tt_learning_assign = t_learning_assign( 1, t_training );
% 
%                         idx_Tr = transpose( tt_learning_assign( 1 : round( length( tt_learning_assign ) / 2 ) ) );
%                         idx_Te = transpose( t_learning_assign( round( length( t_learning_assign ) / 2 ) + 1 : end ) );
%                         data_Tr = transpose( tt_act( :, 1 : round( length( tt_learning_assign ) / 2 ) ) );
%                         data_Te = transpose( t_act( :, round( length( t_learning_assign ) / 2 ) + 1 : end ) );
%                         Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                         idx_out = predict( Mdl, data_Te );
%                         acc1 = idx_out == idx_Te;
% 
%                         idx_Tr = transpose( tt_learning_assign( round( length( tt_learning_assign ) / 2 ) + 1 : end ) );
%                         idx_Te = transpose( t_learning_assign( 1 : round( length( t_learning_assign ) / 2 ) ) );
%                         data_Tr = transpose( tt_act( :, round( length( tt_learning_assign ) / 2 ) + 1 : end ) );
%                         data_Te = transpose( t_act( :, 1 : round( length( t_learning_assign ) / 2 ) ) );
%                         Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                         idx_out = predict( Mdl, data_Te );
%                         acc2 = idx_out == idx_Te;
% 
%                         acc = [ acc2; acc1 ];
%                         acc = reshape( acc, [ length( timeDomain ), length( acc ) / length( timeDomain ) ] );
%                         acc_act{ m1, m2 }{ h, k } = mean( acc, 2, 'omitnan' );
% 
%                         % -----------------------------------------------------
% 
%                         for beh = 1 : 3
%                             for iter = 1 : 30
%                                 idxBehavior = find( learning_assign == beh );
%                                 idxRandom = randperm( size( data_1, 2 ), length( idxBehavior ) );
%                                 idxBehavior = idxBehavior( randperm( length( idxBehavior ) ) );
%                                 idxRandom = idxRandom( randperm( length( idxRandom ) ) );
%                                 idxBehavior_Tr = idxBehavior( 1 : round( length( idxBehavior ) / 2 ) );
%                                 idxBehavior_Te = idxBehavior( ( round( length( idxBehavior ) / 2 ) + 1 : end ) );
%                                 idxRandom_Tr = idxRandom( 1 : round( length( idxRandom ) / 2 ) );
%                                 idxRandom_Te = idxRandom( ( round( length( idxRandom ) / 2 ) + 1 : end ) );
% 
%                                 idx_Tr = [ 1 * ones( length( idxBehavior_Tr ), 1 ); 2 * ones( length( idxRandom_Tr ), 1 ) ];
%                                 idx_Te = [ 1 * ones( length( idxBehavior_Te ), 1 ); 2 * ones( length( idxRandom_Te ), 1 ) ];
%                                 data_Tr = transpose( actt( :, [ idxBehavior_Tr, idxRandom_Tr ] ) );
%                                 data_Te = transpose( actt( :, [ idxBehavior_Te, idxRandom_Te ] ) );
%                                 Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                                 idx_out = predict( Mdl, data_Te );
%                                 acc = idx_out == idx_Te;
%                                 acce_act{ m1, m2 }{ h, k }( beh, iter ) = mean( acc, 1, 'omitnan' );
%                             end
%                         end
%                         clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
% 
%                         % -----------------------------------------------------
% 
%                         act_pool = cell( 1, 3 );
%                         ct_pool = zeros( 1, 3 );
%                         for n = 1 : length( t_learning_assign ) / length( timeDomain )
%                             idx_seq = t_learning_assign( 1, ( n - 1 ) * length( timeDomain ) + 1 );
%                             ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%                             act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = t_act( :, ( n - 1 ) * length( timeDomain ) + [ 1 : length( timeDomain ) ] );
%                         end
%                         for seq = 1 : 3
%                             act_pool{ 2, seq } = median( act_pool{ 1, seq }, 3, 'omitnan' );
%                             act_pool{ 1, seq } = mean( act_pool{ 1, seq }, 3, 'omitnan' );
%                         end
%                         m_act{ m1, m2 }{ h, k } = act_pool;
% 
%                         % -----------------------------------------------------
% 
%                     end
%                 end
%             end
%         end
%     end
%     acc_act_31 = acc_act;
%     acce_act_31 = acce_act;
%     m_act_31 = m_act;
%     clear acths acc_act acce_act m_act
%     clear acth m1 m2 h k actt
%     clear t_learning_assign t_act t_training tt_act tt_learning_assign
%     clear idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc1 acc2 acc
%     clear act_pool ct_pool n idx_seq seq
% 
%     % -------------------------------------------------------------------------
% 
%     t_learning_assign = learning_assign;
%     t_act = data_2;
%     t_act = t_act( :, learning_assign > 0 );
%     t_learning_assign = t_learning_assign( 1, learning_assign > 0 );
%     t_training = timeDomain >= -2 & timeDomain <= 10;
%     t_training = repmat( t_training, [ 1, length( t_learning_assign ) / length( timeDomain ) ] );
%     tt_act = t_act( :, t_training );
%     tt_learning_assign = t_learning_assign( 1, t_training );
% 
%     idx_Tr = transpose( tt_learning_assign( 1 : round( length( tt_learning_assign ) / 2 ) ) );
%     idx_Te = transpose( t_learning_assign( round( length( t_learning_assign ) / 2 ) + 1 : end ) );
%     data_Tr = transpose( tt_act( :, 1 : round( length( tt_learning_assign ) / 2 ) ) );
%     data_Te = transpose( t_act( :, round( length( t_learning_assign ) / 2 ) + 1 : end ) );
%     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%     idx_out = predict( Mdl, data_Te );
%     acc1 = idx_out == idx_Te;
% 
%     idx_Tr = transpose( tt_learning_assign( round( length( tt_learning_assign ) / 2 ) + 1 : end ) );
%     idx_Te = transpose( t_learning_assign( 1 : round( length( t_learning_assign ) / 2 ) ) );
%     data_Tr = transpose( tt_act( :, round( length( tt_learning_assign ) / 2 ) + 1 : end ) );
%     data_Te = transpose( t_act( :, 1 : round( length( t_learning_assign ) / 2 ) ) );
%     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%     idx_out = predict( Mdl, data_Te );
%     acc2 = idx_out == idx_Te;
% 
%     acc = [ acc2; acc1 ];
%     acc = reshape( acc, [ length( timeDomain ), length( acc ) / length( timeDomain ) ] );
%     acc_data2 = mean( acc, 2, 'omitnan' );
%     clear t_training tt_act tt_learning_assign
%     clear idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc1 acc2 acc
% 
%     % -------------------------------------------------------------------------
% 
%     for beh = 1 : 3
%         for iter = 1 : 30
%             idxBehavior = find( learning_assign == beh );
%             idxRandom = randperm( size( data_2, 2 ), length( idxBehavior ) );
%             idxBehavior = idxBehavior( randperm( length( idxBehavior ) ) );
%             idxRandom = idxRandom( randperm( length( idxRandom ) ) );
%             idxBehavior_Tr = idxBehavior( 1 : round( length( idxBehavior ) / 2 ) );
%             idxBehavior_Te = idxBehavior( ( round( length( idxBehavior ) / 2 ) + 1 : end ) );
%             idxRandom_Tr = idxRandom( 1 : round( length( idxRandom ) / 2 ) );
%             idxRandom_Te = idxRandom( ( round( length( idxRandom ) / 2 ) + 1 : end ) );
% 
%             idx_Tr = [ 1 * ones( length( idxBehavior_Tr ), 1 ); 2 * ones( length( idxRandom_Tr ), 1 ) ];
%             idx_Te = [ 1 * ones( length( idxBehavior_Te ), 1 ); 2 * ones( length( idxRandom_Te ), 1 ) ];
%             data_Tr = transpose( data_2( :, [ idxBehavior_Tr, idxRandom_Tr ] ) );
%             data_Te = transpose( data_2( :, [ idxBehavior_Te, idxRandom_Te ] ) );
%             Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%             idx_out = predict( Mdl, data_Te );
%             acc = idx_out == idx_Te;
%             acce_data2( beh, iter ) = mean( acc, 1, 'omitnan' );
%         end
%     end
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
% 
%     % -------------------------------------------------------------------------
% 
%     act_pool = cell( 1, 3 );
%     ct_pool = zeros( 1, 3 );
%     for n = 1 : length( t_learning_assign ) / length( timeDomain )
%         idx_seq = t_learning_assign( 1, ( n - 1 ) * length( timeDomain ) + 1 );
%         ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%         act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = t_act( :, ( n - 1 ) * length( timeDomain ) + [ 1 : length( timeDomain ) ] );
%     end
%     for seq = 1 : 3
%         act_pool{ 2, seq } = median( act_pool{ 1, seq }, 3, 'omitnan' );
%         act_pool{ 1, seq } = mean( act_pool{ 1, seq }, 3, 'omitnan' );
%     end
%     m_data2 = act_pool;
%     clear act_pool ct_pool n idx_seq seq t_learning_assign t_act
% 
%     % -------------------------------------------------------------------------
% 
%     acths = acth_32;
%     acc_act = {};
%     acce_act = {};
%     m_act = {};
%     for m1 = 1 : size( acths, 1 )
%         for m2 = 1 : size( acths, 2 )
%             acth = acths{ m1, m2 };
%             for h = 1 : size( acth, 1 )
%                 for k = 1 : size( acth, 2 )
%                     actt = acth{ h, k };
%                     if ~isempty( actt )
% 
%                         % -----------------------------------------------------
% 
%                         t_learning_assign = learning_assign;
%                         t_act = actt;
%                         t_act = t_act( :, learning_assign > 0 );
%                         t_learning_assign = t_learning_assign( 1, learning_assign > 0 );
%                         t_training = timeDomain >= -2 & timeDomain <= 10;
%                         t_training = repmat( t_training, [ 1, length( t_learning_assign ) / length( timeDomain ) ] );
%                         tt_act = t_act( :, t_training );
%                         tt_learning_assign = t_learning_assign( 1, t_training );
% 
%                         idx_Tr = transpose( tt_learning_assign( 1 : round( length( tt_learning_assign ) / 2 ) ) );
%                         idx_Te = transpose( t_learning_assign( round( length( t_learning_assign ) / 2 ) + 1 : end ) );
%                         data_Tr = transpose( tt_act( :, 1 : round( length( tt_learning_assign ) / 2 ) ) );
%                         data_Te = transpose( t_act( :, round( length( t_learning_assign ) / 2 ) + 1 : end ) );
%                         Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                         idx_out = predict( Mdl, data_Te );
%                         acc1 = idx_out == idx_Te;
% 
%                         idx_Tr = transpose( tt_learning_assign( round( length( tt_learning_assign ) / 2 ) + 1 : end ) );
%                         idx_Te = transpose( t_learning_assign( 1 : round( length( t_learning_assign ) / 2 ) ) );
%                         data_Tr = transpose( tt_act( :, round( length( tt_learning_assign ) / 2 ) + 1 : end ) );
%                         data_Te = transpose( t_act( :, 1 : round( length( t_learning_assign ) / 2 ) ) );
%                         Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                         idx_out = predict( Mdl, data_Te );
%                         acc2 = idx_out == idx_Te;
% 
%                         acc = [ acc2; acc1 ];
%                         acc = reshape( acc, [ length( timeDomain ), length( acc ) / length( timeDomain ) ] );
%                         acc_act{ m1, m2 }{ h, k } = mean( acc, 2, 'omitnan' );
% 
%                         % -----------------------------------------------------
% 
%                         for beh = 1 : 3
%                             for iter = 1 : 30
%                                 idxBehavior = find( learning_assign == beh );
%                                 idxRandom = randperm( size( data_2, 2 ), length( idxBehavior ) );
%                                 idxBehavior = idxBehavior( randperm( length( idxBehavior ) ) );
%                                 idxRandom = idxRandom( randperm( length( idxRandom ) ) );
%                                 idxBehavior_Tr = idxBehavior( 1 : round( length( idxBehavior ) / 2 ) );
%                                 idxBehavior_Te = idxBehavior( ( round( length( idxBehavior ) / 2 ) + 1 : end ) );
%                                 idxRandom_Tr = idxRandom( 1 : round( length( idxRandom ) / 2 ) );
%                                 idxRandom_Te = idxRandom( ( round( length( idxRandom ) / 2 ) + 1 : end ) );
% 
%                                 idx_Tr = [ 1 * ones( length( idxBehavior_Tr ), 1 ); 2 * ones( length( idxRandom_Tr ), 1 ) ];
%                                 idx_Te = [ 1 * ones( length( idxBehavior_Te ), 1 ); 2 * ones( length( idxRandom_Te ), 1 ) ];
%                                 data_Tr = transpose( actt( :, [ idxBehavior_Tr, idxRandom_Tr ] ) );
%                                 data_Te = transpose( actt( :, [ idxBehavior_Te, idxRandom_Te ] ) );
%                                 Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                                 idx_out = predict( Mdl, data_Te );
%                                 acc = idx_out == idx_Te;
%                                 acce_act{ m1, m2 }{ h, k }( beh, iter ) = mean( acc, 1, 'omitnan' );
%                             end
%                         end
%                         clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
% 
%                         % -----------------------------------------------------
% 
%                         act_pool = cell( 1, 3 );
%                         ct_pool = zeros( 1, 3 );
%                         for n = 1 : length( t_learning_assign ) / length( timeDomain )
%                             idx_seq = t_learning_assign( 1, ( n - 1 ) * length( timeDomain ) + 1 );
%                             ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%                             act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = t_act( :, ( n - 1 ) * length( timeDomain ) + [ 1 : length( timeDomain ) ] );
%                         end
%                         for seq = 1 : 3
%                             act_pool{ 2, seq } = median( act_pool{ 1, seq }, 3, 'omitnan' );
%                             act_pool{ 1, seq } = mean( act_pool{ 1, seq }, 3, 'omitnan' );
%                         end
%                         m_act{ m1, m2 }{ h, k } = act_pool;
% 
%                         % -----------------------------------------------------
% 
%                     end
%                 end
%             end
%         end
%     end
%     acc_act_32 = acc_act;
%     acce_act_32 = acce_act;
%     m_act_32 = m_act;
%     clear acths acc_act acce_act m_act
%     clear acth m1 m2 h k actt
%     clear t_learning_assign t_act t_training tt_act tt_learning_assign
%     clear idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc1 acc2 acc
%     clear act_pool ct_pool n idx_seq seq
% 
%     % -------------------------------------------------------------------------
% 
%     t_learning_assign = learning_assign;
%     t_act = data_3;
%     t_act = t_act( :, learning_assign > 0 );
%     t_learning_assign = t_learning_assign( 1, learning_assign > 0 );
%     t_training = timeDomain >= -2 & timeDomain <= 10;
%     t_training = repmat( t_training, [ 1, length( t_learning_assign ) / length( timeDomain ) ] );
%     tt_act = t_act( :, t_training );
%     tt_learning_assign = t_learning_assign( 1, t_training );
% 
%     idx_Tr = transpose( tt_learning_assign( 1 : round( length( tt_learning_assign ) / 2 ) ) );
%     idx_Te = transpose( t_learning_assign( round( length( t_learning_assign ) / 2 ) + 1 : end ) );
%     data_Tr = transpose( tt_act( :, 1 : round( length( tt_learning_assign ) / 2 ) ) );
%     data_Te = transpose( t_act( :, round( length( t_learning_assign ) / 2 ) + 1 : end ) );
%     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%     idx_out = predict( Mdl, data_Te );
%     acc1 = idx_out == idx_Te;
% 
%     idx_Tr = transpose( tt_learning_assign( round( length( tt_learning_assign ) / 2 ) + 1 : end ) );
%     idx_Te = transpose( t_learning_assign( 1 : round( length( t_learning_assign ) / 2 ) ) );
%     data_Tr = transpose( tt_act( :, round( length( tt_learning_assign ) / 2 ) + 1 : end ) );
%     data_Te = transpose( t_act( :, 1 : round( length( t_learning_assign ) / 2 ) ) );
%     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%     idx_out = predict( Mdl, data_Te );
%     acc2 = idx_out == idx_Te;
% 
%     acc = [ acc2; acc1 ];
%     acc = reshape( acc, [ length( timeDomain ), length( acc ) / length( timeDomain ) ] );
%     acc_data3 = mean( acc, 2, 'omitnan' );
%     clear t_training tt_act tt_learning_assign
%     clear idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc1 acc2 acc
% 
%     % -------------------------------------------------------------------------
% 
%     for beh = 1 : 3
%         for iter = 1 : 30
%             idxBehavior = find( learning_assign == beh );
%             idxRandom = randperm( size( data_3, 2 ), length( idxBehavior ) );
%             idxBehavior = idxBehavior( randperm( length( idxBehavior ) ) );
%             idxRandom = idxRandom( randperm( length( idxRandom ) ) );
%             idxBehavior_Tr = idxBehavior( 1 : round( length( idxBehavior ) / 2 ) );
%             idxBehavior_Te = idxBehavior( ( round( length( idxBehavior ) / 2 ) + 1 : end ) );
%             idxRandom_Tr = idxRandom( 1 : round( length( idxRandom ) / 2 ) );
%             idxRandom_Te = idxRandom( ( round( length( idxRandom ) / 2 ) + 1 : end ) );
% 
%             idx_Tr = [ 1 * ones( length( idxBehavior_Tr ), 1 ); 2 * ones( length( idxRandom_Tr ), 1 ) ];
%             idx_Te = [ 1 * ones( length( idxBehavior_Te ), 1 ); 2 * ones( length( idxRandom_Te ), 1 ) ];
%             data_Tr = transpose( data_3( :, [ idxBehavior_Tr, idxRandom_Tr ] ) );
%             data_Te = transpose( data_3( :, [ idxBehavior_Te, idxRandom_Te ] ) );
%             Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%             idx_out = predict( Mdl, data_Te );
%             acc = idx_out == idx_Te;
%             acce_data3( beh, iter ) = mean( acc, 1, 'omitnan' );
%         end
%     end
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
% 
%     % -------------------------------------------------------------------------
% 
%     act_pool = cell( 1, 3 );
%     ct_pool = zeros( 1, 3 );
%     for n = 1 : length( t_learning_assign ) / length( timeDomain )
%         idx_seq = t_learning_assign( 1, ( n - 1 ) * length( timeDomain ) + 1 );
%         ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%         act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = t_act( :, ( n - 1 ) * length( timeDomain ) + [ 1 : length( timeDomain ) ] );
%     end
%     for seq = 1 : 3
%         act_pool{ 2, seq } = median( act_pool{ 1, seq }, 3, 'omitnan' );
%         act_pool{ 1, seq } = mean( act_pool{ 1, seq }, 3, 'omitnan' );
%     end
%     m_data3 = act_pool;
%     clear act_pool ct_pool n idx_seq seq t_learning_assign t_act
% 
%     % -------------------------------------------------------------------------
% 
%     acths = acth_33;
%     acc_act = {};
%     acce_act = {};
%     m_act = {};
%     for m1 = 1 : size( acths, 1 )
%         for m2 = 1 : size( acths, 2 )
%             acth = acths{ m1, m2 };
%             for h = 1 : size( acth, 1 )
%                 for k = 1 : size( acth, 2 )
%                     actt = acth{ h, k };
%                     if ~isempty( actt )
% 
%                         % -----------------------------------------------------
% 
%                         t_learning_assign = learning_assign;
%                         t_act = actt;
%                         t_act = t_act( :, learning_assign > 0 );
%                         t_learning_assign = t_learning_assign( 1, learning_assign > 0 );
%                         t_training = timeDomain >= -2 & timeDomain <= 10;
%                         t_training = repmat( t_training, [ 1, length( t_learning_assign ) / length( timeDomain ) ] );
%                         tt_act = t_act( :, t_training );
%                         tt_learning_assign = t_learning_assign( 1, t_training );
% 
%                         idx_Tr = transpose( tt_learning_assign( 1 : round( length( tt_learning_assign ) / 2 ) ) );
%                         idx_Te = transpose( t_learning_assign( round( length( t_learning_assign ) / 2 ) + 1 : end ) );
%                         data_Tr = transpose( tt_act( :, 1 : round( length( tt_learning_assign ) / 2 ) ) );
%                         data_Te = transpose( t_act( :, round( length( t_learning_assign ) / 2 ) + 1 : end ) );
%                         Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                         idx_out = predict( Mdl, data_Te );
%                         acc1 = idx_out == idx_Te;
% 
%                         idx_Tr = transpose( tt_learning_assign( round( length( tt_learning_assign ) / 2 ) + 1 : end ) );
%                         idx_Te = transpose( t_learning_assign( 1 : round( length( t_learning_assign ) / 2 ) ) );
%                         data_Tr = transpose( tt_act( :, round( length( tt_learning_assign ) / 2 ) + 1 : end ) );
%                         data_Te = transpose( t_act( :, 1 : round( length( t_learning_assign ) / 2 ) ) );
%                         Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                         idx_out = predict( Mdl, data_Te );
%                         acc2 = idx_out == idx_Te;
% 
%                         acc = [ acc2; acc1 ];
%                         acc = reshape( acc, [ length( timeDomain ), length( acc ) / length( timeDomain ) ] );
%                         acc_act{ m1, m2 }{ h, k } = mean( acc, 2, 'omitnan' );
% 
%                         % -----------------------------------------------------
% 
%                         for beh = 1 : 3
%                             for iter = 1 : 30
%                                 idxBehavior = find( learning_assign == beh );
%                                 idxRandom = randperm( size( data_3, 2 ), length( idxBehavior ) );
%                                 idxBehavior = idxBehavior( randperm( length( idxBehavior ) ) );
%                                 idxRandom = idxRandom( randperm( length( idxRandom ) ) );
%                                 idxBehavior_Tr = idxBehavior( 1 : round( length( idxBehavior ) / 2 ) );
%                                 idxBehavior_Te = idxBehavior( ( round( length( idxBehavior ) / 2 ) + 1 : end ) );
%                                 idxRandom_Tr = idxRandom( 1 : round( length( idxRandom ) / 2 ) );
%                                 idxRandom_Te = idxRandom( ( round( length( idxRandom ) / 2 ) + 1 : end ) );
% 
%                                 idx_Tr = [ 1 * ones( length( idxBehavior_Tr ), 1 ); 2 * ones( length( idxRandom_Tr ), 1 ) ];
%                                 idx_Te = [ 1 * ones( length( idxBehavior_Te ), 1 ); 2 * ones( length( idxRandom_Te ), 1 ) ];
%                                 data_Tr = transpose( actt( :, [ idxBehavior_Tr, idxRandom_Tr ] ) );
%                                 data_Te = transpose( actt( :, [ idxBehavior_Te, idxRandom_Te ] ) );
%                                 Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                                 idx_out = predict( Mdl, data_Te );
%                                 acc = idx_out == idx_Te;
%                                 acce_act{ m1, m2 }{ h, k }( beh, iter ) = mean( acc, 1, 'omitnan' );
%                             end
%                         end
%                         clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
% 
%                         % -----------------------------------------------------
% 
%                         act_pool = cell( 1, 3 );
%                         ct_pool = zeros( 1, 3 );
%                         for n = 1 : length( t_learning_assign ) / length( timeDomain )
%                             idx_seq = t_learning_assign( 1, ( n - 1 ) * length( timeDomain ) + 1 );
%                             ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%                             act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = t_act( :, ( n - 1 ) * length( timeDomain ) + [ 1 : length( timeDomain ) ] );
%                         end
%                         for seq = 1 : 3
%                             act_pool{ 2, seq } = median( act_pool{ 1, seq }, 3, 'omitnan' );
%                             act_pool{ 1, seq } = mean( act_pool{ 1, seq }, 3, 'omitnan' );
%                         end
%                         m_act{ m1, m2 }{ h, k } = act_pool;
% 
%                         % -----------------------------------------------------
% 
%                     end
%                 end
%             end
%         end
%     end
%     acc_act_33 = acc_act;
%     acce_act_33 = acce_act;
%     m_act_33 = m_act;
%     clear acths acc_act acce_act m_act
%     clear acth m1 m2 h k actt
%     clear t_learning_assign t_act t_training tt_act tt_learning_assign
%     clear idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc1 acc2 acc
%     clear act_pool ct_pool n idx_seq seq
% 
%     % -------------------------------------------------------------------------
% 
%     t_learning_assign = learning_assign;
%     t_act = data_4;
%     t_act = t_act( :, learning_assign > 0 );
%     t_learning_assign = t_learning_assign( 1, learning_assign > 0 );
%     t_training = timeDomain >= -2 & timeDomain <= 10;
%     t_training = repmat( t_training, [ 1, length( t_learning_assign ) / length( timeDomain ) ] );
%     tt_act = t_act( :, t_training );
%     tt_learning_assign = t_learning_assign( 1, t_training );
% 
%     idx_Tr = transpose( tt_learning_assign( 1 : round( length( tt_learning_assign ) / 2 ) ) );
%     idx_Te = transpose( t_learning_assign( round( length( t_learning_assign ) / 2 ) + 1 : end ) );
%     data_Tr = transpose( tt_act( :, 1 : round( length( tt_learning_assign ) / 2 ) ) );
%     data_Te = transpose( t_act( :, round( length( t_learning_assign ) / 2 ) + 1 : end ) );
%     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%     idx_out = predict( Mdl, data_Te );
%     acc1 = idx_out == idx_Te;
% 
%     idx_Tr = transpose( tt_learning_assign( round( length( tt_learning_assign ) / 2 ) + 1 : end ) );
%     idx_Te = transpose( t_learning_assign( 1 : round( length( t_learning_assign ) / 2 ) ) );
%     data_Tr = transpose( tt_act( :, round( length( tt_learning_assign ) / 2 ) + 1 : end ) );
%     data_Te = transpose( t_act( :, 1 : round( length( t_learning_assign ) / 2 ) ) );
%     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%     idx_out = predict( Mdl, data_Te );
%     acc2 = idx_out == idx_Te;
% 
%     acc = [ acc2; acc1 ];
%     acc = reshape( acc, [ length( timeDomain ), length( acc ) / length( timeDomain ) ] );
%     acc_data4 = mean( acc, 2, 'omitnan' );
%     clear t_training tt_act tt_learning_assign
%     clear idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc1 acc2 acc
% 
%     % -------------------------------------------------------------------------
% 
%     for beh = 1 : 3
%         for iter = 1 : 30
%             idxBehavior = find( learning_assign == beh );
%             idxRandom = randperm( size( data_4, 2 ), length( idxBehavior ) );
%             idxBehavior = idxBehavior( randperm( length( idxBehavior ) ) );
%             idxRandom = idxRandom( randperm( length( idxRandom ) ) );
%             idxBehavior_Tr = idxBehavior( 1 : round( length( idxBehavior ) / 2 ) );
%             idxBehavior_Te = idxBehavior( ( round( length( idxBehavior ) / 2 ) + 1 : end ) );
%             idxRandom_Tr = idxRandom( 1 : round( length( idxRandom ) / 2 ) );
%             idxRandom_Te = idxRandom( ( round( length( idxRandom ) / 2 ) + 1 : end ) );
% 
%             idx_Tr = [ 1 * ones( length( idxBehavior_Tr ), 1 ); 2 * ones( length( idxRandom_Tr ), 1 ) ];
%             idx_Te = [ 1 * ones( length( idxBehavior_Te ), 1 ); 2 * ones( length( idxRandom_Te ), 1 ) ];
%             data_Tr = transpose( data_4( :, [ idxBehavior_Tr, idxRandom_Tr ] ) );
%             data_Te = transpose( data_4( :, [ idxBehavior_Te, idxRandom_Te ] ) );
%             Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%             idx_out = predict( Mdl, data_Te );
%             acc = idx_out == idx_Te;
%             acce_data4( beh, iter ) = mean( acc, 1, 'omitnan' );
%         end
%     end
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
% 
%     % -------------------------------------------------------------------------
% 
%     act_pool = cell( 1, 3 );
%     ct_pool = zeros( 1, 3 );
%     for n = 1 : length( t_learning_assign ) / length( timeDomain )
%         idx_seq = t_learning_assign( 1, ( n - 1 ) * length( timeDomain ) + 1 );
%         ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%         act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = t_act( :, ( n - 1 ) * length( timeDomain ) + [ 1 : length( timeDomain ) ] );
%     end
%     for seq = 1 : 3
%         act_pool{ 2, seq } = median( act_pool{ 1, seq }, 3, 'omitnan' );
%         act_pool{ 1, seq } = mean( act_pool{ 1, seq }, 3, 'omitnan' );
%     end
%     m_data4 = act_pool;
%     clear act_pool ct_pool n idx_seq seq t_learning_assign t_act
% 
%     % -------------------------------------------------------------------------
% 
%     acths = acth_34;
%     acc_act = {};
%     acce_act = {};
%     m_act = {};
%     for m1 = 1 : size( acths, 1 )
%         for m2 = 1 : size( acths, 2 )
%             acth = acths{ m1, m2 };
%             for h = 1 : size( acth, 1 )
%                 for k = 1 : size( acth, 2 )
%                     actt = acth{ h, k };
%                     if ~isempty( actt )
% 
%                         % -----------------------------------------------------
% 
%                         t_learning_assign = learning_assign;
%                         t_act = actt;
%                         t_act = t_act( :, learning_assign > 0 );
%                         t_learning_assign = t_learning_assign( 1, learning_assign > 0 );
%                         t_training = timeDomain >= -2 & timeDomain <= 10;
%                         t_training = repmat( t_training, [ 1, length( t_learning_assign ) / length( timeDomain ) ] );
%                         tt_act = t_act( :, t_training );
%                         tt_learning_assign = t_learning_assign( 1, t_training );
% 
%                         idx_Tr = transpose( tt_learning_assign( 1 : round( length( tt_learning_assign ) / 2 ) ) );
%                         idx_Te = transpose( t_learning_assign( round( length( t_learning_assign ) / 2 ) + 1 : end ) );
%                         data_Tr = transpose( tt_act( :, 1 : round( length( tt_learning_assign ) / 2 ) ) );
%                         data_Te = transpose( t_act( :, round( length( t_learning_assign ) / 2 ) + 1 : end ) );
%                         Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                         idx_out = predict( Mdl, data_Te );
%                         acc1 = idx_out == idx_Te;
% 
%                         idx_Tr = transpose( tt_learning_assign( round( length( tt_learning_assign ) / 2 ) + 1 : end ) );
%                         idx_Te = transpose( t_learning_assign( 1 : round( length( t_learning_assign ) / 2 ) ) );
%                         data_Tr = transpose( tt_act( :, round( length( tt_learning_assign ) / 2 ) + 1 : end ) );
%                         data_Te = transpose( t_act( :, 1 : round( length( t_learning_assign ) / 2 ) ) );
%                         Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                         idx_out = predict( Mdl, data_Te );
%                         acc2 = idx_out == idx_Te;
% 
%                         acc = [ acc2; acc1 ];
%                         acc = reshape( acc, [ length( timeDomain ), length( acc ) / length( timeDomain ) ] );
%                         acc_act{ m1, m2 }{ h, k } = mean( acc, 2, 'omitnan' );
% 
%                         % -----------------------------------------------------
% 
%                         for beh = 1 : 3
%                             for iter = 1 : 30
%                                 idxBehavior = find( learning_assign == beh );
%                                 idxRandom = randperm( size( data_4, 2 ), length( idxBehavior ) );
%                                 idxBehavior = idxBehavior( randperm( length( idxBehavior ) ) );
%                                 idxRandom = idxRandom( randperm( length( idxRandom ) ) );
%                                 idxBehavior_Tr = idxBehavior( 1 : round( length( idxBehavior ) / 2 ) );
%                                 idxBehavior_Te = idxBehavior( ( round( length( idxBehavior ) / 2 ) + 1 : end ) );
%                                 idxRandom_Tr = idxRandom( 1 : round( length( idxRandom ) / 2 ) );
%                                 idxRandom_Te = idxRandom( ( round( length( idxRandom ) / 2 ) + 1 : end ) );
% 
%                                 idx_Tr = [ 1 * ones( length( idxBehavior_Tr ), 1 ); 2 * ones( length( idxRandom_Tr ), 1 ) ];
%                                 idx_Te = [ 1 * ones( length( idxBehavior_Te ), 1 ); 2 * ones( length( idxRandom_Te ), 1 ) ];
%                                 data_Tr = transpose( actt( :, [ idxBehavior_Tr, idxRandom_Tr ] ) );
%                                 data_Te = transpose( actt( :, [ idxBehavior_Te, idxRandom_Te ] ) );
%                                 Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                                 idx_out = predict( Mdl, data_Te );
%                                 acc = idx_out == idx_Te;
%                                 acce_act{ m1, m2 }{ h, k }( beh, iter ) = mean( acc, 1, 'omitnan' );
%                             end
%                         end
%                         clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
% 
%                         % -----------------------------------------------------
% 
%                         act_pool = cell( 1, 3 );
%                         ct_pool = zeros( 1, 3 );
%                         for n = 1 : length( t_learning_assign ) / length( timeDomain )
%                             idx_seq = t_learning_assign( 1, ( n - 1 ) * length( timeDomain ) + 1 );
%                             ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%                             act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = t_act( :, ( n - 1 ) * length( timeDomain ) + [ 1 : length( timeDomain ) ] );
%                         end
%                         for seq = 1 : 3
%                             act_pool{ 2, seq } = median( act_pool{ 1, seq }, 3, 'omitnan' );
%                             act_pool{ 1, seq } = mean( act_pool{ 1, seq }, 3, 'omitnan' );
%                         end
%                         m_act{ m1, m2 }{ h, k } = act_pool;
% 
%                         % -----------------------------------------------------
% 
%                     end
%                 end
%             end
%         end
%     end
%     acc_act_34 = acc_act;
%     acce_act_34 = acce_act;
%     m_act_34 = m_act;
%     clear acths acc_act acce_act m_act
%     clear acth m1 m2 h k actt
%     clear t_learning_assign t_act t_training tt_act tt_learning_assign
%     clear idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc1 acc2 acc
%     clear act_pool ct_pool n idx_seq seq
% 
%     % -------------------------------------------------------------------------
% 
%     save( [ 'Storage_TW_EEG_Parkinson_HSM_Eval_0', fname( 30 : end ) ], ...
%         'acc_data1', 'acce_data1', 'm_data1', ...
%         'acc_data2', 'acce_data2', 'm_data2', ...
%         'acc_data3', 'acce_data3', 'm_data3', ...
%         'acc_data4', 'acce_data4', 'm_data4', ...
%         'acc_act_31', 'acce_act_31', 'm_act_31', ...
%         'acc_act_32', 'acce_act_32', 'm_act_32', ...
%         'acc_act_33', 'acce_act_33', 'm_act_33', ...
%         'acc_act_34', 'acce_act_34', 'm_act_34', ...
%         '-v7.3' )
% 
% 
%     clear learning_assign timeDomain
%     clear acc_data1 acce_data1 m_data1 acc_data2 acce_data2 m_data2 acc_data3 acce_data3 m_data3 acc_data4 acce_data4 m_data4 acc_act_31 acce_act_31 m_act_31 acc_act_32 acce_act_32 m_act_32 acc_act_33 acce_act_33 m_act_33 acc_act_34 acce_act_34 m_act_34
%     clear acth_31 acth_32 acth_33 acth_34
%     clear event data data_1 data_2 data_3 data_4
%     clear fname fname0
% 
%     disp( [ 'HSM_Eval 0: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
% 
% end; clear fn
% 
