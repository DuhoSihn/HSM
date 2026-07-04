% Process_Hierarchy_of_Supported_Modules
% EEG_Parkinson_woM
clear; close all; clc



%% Make, Data for EEG_Parkinson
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
%     data_1 = abs( data_D );
%     data_2 = abs( data_T );
%     data_3 = abs( data_A );
%     data_4 = abs( data_B );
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
%     save( [ 'Storage_EEG_Parkinson_Data', fname( 4 : end ) ], ...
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
% flist = dir( 'Storage_EEG_Parkinson_Data*.mat' );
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
%     save( [ 'Storage_EEG_Parkinson_HSM_Initial', fname( 27 : end ) ], ...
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
% flist = dir( 'Storage_EEG_Parkinson_Data*.mat' );
% flist0 = dir( 'Storage_EEG_Parkinson_HSM_Initial*.mat' );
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
%     vars.C_activation = repmat( vars.C_activation( 2 ), [ 1, 3 ] );
%     vars.C_recurrent_module = 0;
%     vars.C_recurrent_unit = 0;
% 
%     acth_31 = {};
% 
%     vars.learning = 'off';% 'on', 'off', or 'assign'.
%     [ vars, act ] = woM_process_GPU( vars, [ data_1 ] );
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
%             [ vars, ~ ] = woM_process_GPU( vars, [ data_1 ] );
%         end
% 
%         vars.learning = 'off';% 'on', 'off', or 'assign'.
%         [ vars, act ] = woM_process_GPU( vars, [ data_1 ] );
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
%     vars.C_activation = repmat( vars.C_activation( 2 ), [ 1, 3 ] );
%     vars.C_recurrent_module = 0;
%     vars.C_recurrent_unit = 0;
% 
%     acth_32 = {};
% 
%     vars.learning = 'off';% 'on', 'off', or 'assign'.
%     [ vars, act ] = woM_process_GPU( vars, [ data_2 ] );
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
%             [ vars, ~ ] = woM_process_GPU( vars, [ data_2 ] );
%         end
% 
%         vars.learning = 'off';% 'on', 'off', or 'assign'.
%         [ vars, act ] = woM_process_GPU( vars, [ data_2 ] );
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
%     vars.C_activation = repmat( vars.C_activation( 2 ), [ 1, 3 ] );
%     vars.C_recurrent_module = 0;
%     vars.C_recurrent_unit = 0;
% 
%     acth_33 = {};
% 
%     vars.learning = 'off';% 'on', 'off', or 'assign'.
%     [ vars, act ] = woM_process_GPU( vars, [ data_3 ] );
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
%             [ vars, ~ ] = woM_process_GPU( vars, [ data_3 ] );
%         end
% 
%         vars.learning = 'off';% 'on', 'off', or 'assign'.
%         [ vars, act ] = woM_process_GPU( vars, [ data_3 ] );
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
%     vars.C_activation = repmat( vars.C_activation( 2 ), [ 1, 3 ] );
%     vars.C_recurrent_module = 0;
%     vars.C_recurrent_unit = 0;
% 
%     acth_34 = {};
% 
%     vars.learning = 'off';% 'on', 'off', or 'assign'.
%     [ vars, act ] = woM_process_GPU( vars, [ data_4 ] );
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
%             [ vars, ~ ] = woM_process_GPU( vars, [ data_4 ] );
%         end
% 
%         vars.learning = 'off';% 'on', 'off', or 'assign'.
%         [ vars, act ] = woM_process_GPU( vars, [ data_4 ] );
% 
%         acth = HSM_split( vars, act );
%         acth_34{ 1 + iter_out, 1 } = acth;
% 
%     end
% 
%     save( [ 'Storage_EEG_Parkinson_HSM_Process_1', fname( 27 : end ) ], ...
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
% flist = dir( 'Storage_EEG_Parkinson_Data*.mat' );
% flist0 = dir( 'Storage_EEG_Parkinson_HSM_Process_1*.mat' );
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
%     save( [ 'Storage_EEG_Parkinson_HSM_Eval_0', fname( 27 : end ) ], ...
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

%% Evaluate, EEG Parkinson for 1-data
%
% flist = dir( 'Storage_EEG_Parkinson_Data*.mat' );
% flist0 = dir( 'Storage_EEG_Parkinson_HSM_Process_1*.mat' );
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
%     half_width = 2;
%
%     mdata_1 = mean( data_1, 1 );
%     mdata_2 = mean( data_2, 1 );
%     mdata_3 = mean( data_3, 1 );
%     mdata_4 = mean( data_4, 1 );
%     smdata_1 = movmean( mdata_1, 2 * half_width + 1 );
%     smdata_2 = movmean( mdata_2, 2 * half_width + 1 );
%     smdata_3 = movmean( mdata_3, 2 * half_width + 1 );
%     smdata_4 = movmean( mdata_4, 2 * half_width + 1 );
%     [ pks_1p, locs_1p ] = findpeaks( smdata_1, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_1n, locs_1n ] = findpeaks( -smdata_1, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_2p, locs_2p ] = findpeaks( smdata_2, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_2n, locs_2n ] = findpeaks( -smdata_2, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_3p, locs_3p ] = findpeaks( smdata_3, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_3n, locs_3n ] = findpeaks( -smdata_3, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_4p, locs_4p ] = findpeaks( smdata_4, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_4n, locs_4n ] = findpeaks( -smdata_4, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%
%     event_1 = [ [ locs_1p; 1 * ones( 1, length( locs_1p ) ) ], [ locs_1n; 2 * ones( 1, length( locs_1n ) ) ] ];
%     event_2 = [ [ locs_2p; 1 * ones( 1, length( locs_2p ) ) ], [ locs_2n; 2 * ones( 1, length( locs_2n ) ) ] ];
%     event_3 = [ [ locs_3p; 1 * ones( 1, length( locs_3p ) ) ], [ locs_3n; 2 * ones( 1, length( locs_3n ) ) ] ];
%     event_4 = [ [ locs_4p; 1 * ones( 1, length( locs_4p ) ) ], [ locs_4n; 2 * ones( 1, length( locs_4n ) ) ] ];
%     [ ~, sort_idx_1 ] = sort( event_1( 1, : ) );
%     [ ~, sort_idx_2 ] = sort( event_2( 1, : ) );
%     [ ~, sort_idx_3 ] = sort( event_3( 1, : ) );
%     [ ~, sort_idx_4 ] = sort( event_4( 1, : ) );
%     event_1 = event_1( :, sort_idx_1 );
%     event_2 = event_2( :, sort_idx_2 );
%     event_3 = event_3( :, sort_idx_3 );
%     event_4 = event_4( :, sort_idx_4 );
%     clear half_width mdata_1 mdata_2 mdata_3 mdata_4 smdata_1 smdata_2 smdata_3 smdata_4 pks_1p pks_1n pks_2p pks_2n pks_3p pks_3n pks_4p pks_4n locs_1p locs_1n locs_2p locs_2n locs_3p locs_3n locs_4p locs_4n sort_idx_1 sort_idx_2 sort_idx_3 sort_idx_4
%
%     % -------------------------------------------------------------------------
%
%     data = data_1;
%     event = event_1;
%
%     % -------------------------------------------------------------------------
%
%     for beh = 1 : 2
%         for iter = 1 : 30
%             idxBehavior = event( 1, event( 2, : ) == beh );
%             idxRandom = randperm( size( data, 2 ), length( idxBehavior ) );
%             idxBehavior = idxBehavior( randperm( length( idxBehavior ) ) );
%             idxRandom = idxRandom( randperm( length( idxRandom ) ) );
%             idxBehavior_Tr = idxBehavior( 1 : round( length( idxBehavior ) / 2 ) );
%             idxBehavior_Te = idxBehavior( ( round( length( idxBehavior ) / 2 ) + 1 : end ) );
%             idxRandom_Tr = idxRandom( 1 : round( length( idxRandom ) / 2 ) );
%             idxRandom_Te = idxRandom( ( round( length( idxRandom ) / 2 ) + 1 : end ) );
%
%             idx_Tr = [ 1 * ones( length( idxBehavior_Tr ), 1 ); 2 * ones( length( idxRandom_Tr ), 1 ) ];
%             idx_Te = [ 1 * ones( length( idxBehavior_Te ), 1 ); 2 * ones( length( idxRandom_Te ), 1 ) ];
%             data_Tr = transpose( data( :, [ idxBehavior_Tr, idxRandom_Tr ] ) );
%             data_Te = transpose( data( :, [ idxBehavior_Te, idxRandom_Te ] ) );
%             Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%             idx_out = predict( Mdl, data_Te );
%             acc = idx_out == idx_Te;
%             acc_data1( beh, iter ) = mean( acc, 1, 'omitnan' );
%         end
%     end
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%
%     % -------------------------------------------------------------------------
%
%     act_pool = cell( 1, 2 );
%     for beh = 1 : 2
%         idxBehavior = event( 1, event( 2, : ) == beh );
%         idxBehavior = idxBehavior( idxBehavior >= 11 & idxBehavior <= size( data, 2 ) - 10 );
%         for n = 1 : length( idxBehavior )
%             act_pool{ 1, beh }( :, :, n ) = data( :, idxBehavior( n ) + [ -10 : 10 ] );
%         end
%         act_pool{ 2, beh } = median( act_pool{ 1, beh }, 3, 'omitnan' );
%         act_pool{ 1, beh } = mean( act_pool{ 1, beh }, 3, 'omitnan' );
%     end
%     m_data1 = act_pool;
%     clear act_pool beh idxBehavior n
%
%     % -------------------------------------------------------------------------
%
%     acths = acth_31;
%     acc_act = {};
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
%                         for beh = 1 : 2
%                             for iter = 1 : 30
%                                 idxBehavior = event( 1, event( 2, : ) == beh );
%                                 idxRandom = randperm( size( data, 2 ), length( idxBehavior ) );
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
%                                 acc_act{ m1, m2 }{ h, k }( beh, iter ) = mean( acc, 1, 'omitnan' );
%                             end
%                         end
%
%                         % -----------------------------------------------------
%
%                         act_pool = cell( 1, 2 );
%                         for beh = 1 : 2
%                             idxBehavior = event( 1, event( 2, : ) == beh );
%                             idxBehavior = idxBehavior( idxBehavior >= 11 & idxBehavior <= size( data, 2 ) - 10 );
%                             for n = 1 : length( idxBehavior )
%                                 act_pool{ 1, beh }( :, :, n ) = actt( :, idxBehavior( n ) + [ -10 : 10 ] );
%                             end
%                             act_pool{ 2, beh } = median( act_pool{ 1, beh }, 3, 'omitnan' );
%                             act_pool{ 1, beh } = mean( act_pool{ 1, beh }, 3, 'omitnan' );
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
%     m_act_31 = m_act;
%     clear acths acc_act m_act
%     clear acth m1 m2 h k actt
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%     clear act_pool beh idxBehavior n
%
%     % -------------------------------------------------------------------------
%
%     data = data_2;
%     event = event_2;
%
%     % -------------------------------------------------------------------------
%
%     for beh = 1 : 2
%         for iter = 1 : 30
%             idxBehavior = event( 1, event( 2, : ) == beh );
%             idxRandom = randperm( size( data, 2 ), length( idxBehavior ) );
%             idxBehavior = idxBehavior( randperm( length( idxBehavior ) ) );
%             idxRandom = idxRandom( randperm( length( idxRandom ) ) );
%             idxBehavior_Tr = idxBehavior( 1 : round( length( idxBehavior ) / 2 ) );
%             idxBehavior_Te = idxBehavior( ( round( length( idxBehavior ) / 2 ) + 1 : end ) );
%             idxRandom_Tr = idxRandom( 1 : round( length( idxRandom ) / 2 ) );
%             idxRandom_Te = idxRandom( ( round( length( idxRandom ) / 2 ) + 1 : end ) );
%
%             idx_Tr = [ 1 * ones( length( idxBehavior_Tr ), 1 ); 2 * ones( length( idxRandom_Tr ), 1 ) ];
%             idx_Te = [ 1 * ones( length( idxBehavior_Te ), 1 ); 2 * ones( length( idxRandom_Te ), 1 ) ];
%             data_Tr = transpose( data( :, [ idxBehavior_Tr, idxRandom_Tr ] ) );
%             data_Te = transpose( data( :, [ idxBehavior_Te, idxRandom_Te ] ) );
%             Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%             idx_out = predict( Mdl, data_Te );
%             acc = idx_out == idx_Te;
%             acc_data2( beh, iter ) = mean( acc, 1, 'omitnan' );
%         end
%     end
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%
%     % -------------------------------------------------------------------------
%
%     act_pool = cell( 1, 2 );
%     for beh = 1 : 2
%         idxBehavior = event( 1, event( 2, : ) == beh );
%         idxBehavior = idxBehavior( idxBehavior >= 11 & idxBehavior <= size( data, 2 ) - 10 );
%         for n = 1 : length( idxBehavior )
%             act_pool{ 1, beh }( :, :, n ) = data( :, idxBehavior( n ) + [ -10 : 10 ] );
%         end
%         act_pool{ 2, beh } = median( act_pool{ 1, beh }, 3, 'omitnan' );
%         act_pool{ 1, beh } = mean( act_pool{ 1, beh }, 3, 'omitnan' );
%     end
%     m_data2 = act_pool;
%     clear act_pool beh idxBehavior n
%
%     % -------------------------------------------------------------------------
%
%     acths = acth_32;
%     acc_act = {};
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
%                         for beh = 1 : 2
%                             for iter = 1 : 30
%                                 idxBehavior = event( 1, event( 2, : ) == beh );
%                                 idxRandom = randperm( size( data, 2 ), length( idxBehavior ) );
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
%                                 acc_act{ m1, m2 }{ h, k }( beh, iter ) = mean( acc, 1, 'omitnan' );
%                             end
%                         end
%
%                         % -----------------------------------------------------
%
%                         act_pool = cell( 1, 2 );
%                         for beh = 1 : 2
%                             idxBehavior = event( 1, event( 2, : ) == beh );
%                             idxBehavior = idxBehavior( idxBehavior >= 11 & idxBehavior <= size( data, 2 ) - 10 );
%                             for n = 1 : length( idxBehavior )
%                                 act_pool{ 1, beh }( :, :, n ) = actt( :, idxBehavior( n ) + [ -10 : 10 ] );
%                             end
%                             act_pool{ 2, beh } = median( act_pool{ 1, beh }, 3, 'omitnan' );
%                             act_pool{ 1, beh } = mean( act_pool{ 1, beh }, 3, 'omitnan' );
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
%     m_act_32 = m_act;
%     clear acths acc_act m_act
%     clear acth m1 m2 h k actt
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%     clear act_pool beh idxBehavior n
%
%     % -------------------------------------------------------------------------
%
%     data = data_3;
%     event = event_3;
%
%     % -------------------------------------------------------------------------
%
%     for beh = 1 : 2
%         for iter = 1 : 30
%             idxBehavior = event( 1, event( 2, : ) == beh );
%             idxRandom = randperm( size( data, 2 ), length( idxBehavior ) );
%             idxBehavior = idxBehavior( randperm( length( idxBehavior ) ) );
%             idxRandom = idxRandom( randperm( length( idxRandom ) ) );
%             idxBehavior_Tr = idxBehavior( 1 : round( length( idxBehavior ) / 2 ) );
%             idxBehavior_Te = idxBehavior( ( round( length( idxBehavior ) / 2 ) + 1 : end ) );
%             idxRandom_Tr = idxRandom( 1 : round( length( idxRandom ) / 2 ) );
%             idxRandom_Te = idxRandom( ( round( length( idxRandom ) / 2 ) + 1 : end ) );
%
%             idx_Tr = [ 1 * ones( length( idxBehavior_Tr ), 1 ); 2 * ones( length( idxRandom_Tr ), 1 ) ];
%             idx_Te = [ 1 * ones( length( idxBehavior_Te ), 1 ); 2 * ones( length( idxRandom_Te ), 1 ) ];
%             data_Tr = transpose( data( :, [ idxBehavior_Tr, idxRandom_Tr ] ) );
%             data_Te = transpose( data( :, [ idxBehavior_Te, idxRandom_Te ] ) );
%             Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%             idx_out = predict( Mdl, data_Te );
%             acc = idx_out == idx_Te;
%             acc_data3( beh, iter ) = mean( acc, 1, 'omitnan' );
%         end
%     end
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%
%     % -------------------------------------------------------------------------
%
%     act_pool = cell( 1, 2 );
%     for beh = 1 : 2
%         idxBehavior = event( 1, event( 2, : ) == beh );
%         idxBehavior = idxBehavior( idxBehavior >= 11 & idxBehavior <= size( data, 2 ) - 10 );
%         for n = 1 : length( idxBehavior )
%             act_pool{ 1, beh }( :, :, n ) = data( :, idxBehavior( n ) + [ -10 : 10 ] );
%         end
%         act_pool{ 2, beh } = median( act_pool{ 1, beh }, 3, 'omitnan' );
%         act_pool{ 1, beh } = mean( act_pool{ 1, beh }, 3, 'omitnan' );
%     end
%     m_data3 = act_pool;
%     clear act_pool beh idxBehavior n
%
%     % -------------------------------------------------------------------------
%
%     acths = acth_33;
%     acc_act = {};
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
%                         for beh = 1 : 2
%                             for iter = 1 : 30
%                                 idxBehavior = event( 1, event( 2, : ) == beh );
%                                 idxRandom = randperm( size( data, 2 ), length( idxBehavior ) );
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
%                                 acc_act{ m1, m2 }{ h, k }( beh, iter ) = mean( acc, 1, 'omitnan' );
%                             end
%                         end
%
%                         % -----------------------------------------------------
%
%                         act_pool = cell( 1, 2 );
%                         for beh = 1 : 2
%                             idxBehavior = event( 1, event( 2, : ) == beh );
%                             idxBehavior = idxBehavior( idxBehavior >= 11 & idxBehavior <= size( data, 2 ) - 10 );
%                             for n = 1 : length( idxBehavior )
%                                 act_pool{ 1, beh }( :, :, n ) = actt( :, idxBehavior( n ) + [ -10 : 10 ] );
%                             end
%                             act_pool{ 2, beh } = median( act_pool{ 1, beh }, 3, 'omitnan' );
%                             act_pool{ 1, beh } = mean( act_pool{ 1, beh }, 3, 'omitnan' );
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
%     m_act_33 = m_act;
%     clear acths acc_act m_act
%     clear acth m1 m2 h k actt
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%     clear act_pool beh idxBehavior n
%
%     % -------------------------------------------------------------------------
%
%     data = data_4;
%     event = event_4;
%
%     % -------------------------------------------------------------------------
%
%     for beh = 1 : 2
%         for iter = 1 : 30
%             idxBehavior = event( 1, event( 2, : ) == beh );
%             idxRandom = randperm( size( data, 2 ), length( idxBehavior ) );
%             idxBehavior = idxBehavior( randperm( length( idxBehavior ) ) );
%             idxRandom = idxRandom( randperm( length( idxRandom ) ) );
%             idxBehavior_Tr = idxBehavior( 1 : round( length( idxBehavior ) / 2 ) );
%             idxBehavior_Te = idxBehavior( ( round( length( idxBehavior ) / 2 ) + 1 : end ) );
%             idxRandom_Tr = idxRandom( 1 : round( length( idxRandom ) / 2 ) );
%             idxRandom_Te = idxRandom( ( round( length( idxRandom ) / 2 ) + 1 : end ) );
%
%             idx_Tr = [ 1 * ones( length( idxBehavior_Tr ), 1 ); 2 * ones( length( idxRandom_Tr ), 1 ) ];
%             idx_Te = [ 1 * ones( length( idxBehavior_Te ), 1 ); 2 * ones( length( idxRandom_Te ), 1 ) ];
%             data_Tr = transpose( data( :, [ idxBehavior_Tr, idxRandom_Tr ] ) );
%             data_Te = transpose( data( :, [ idxBehavior_Te, idxRandom_Te ] ) );
%             Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%             idx_out = predict( Mdl, data_Te );
%             acc = idx_out == idx_Te;
%             acc_data4( beh, iter ) = mean( acc, 1, 'omitnan' );
%         end
%     end
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%
%     % -------------------------------------------------------------------------
%
%     act_pool = cell( 1, 2 );
%     for beh = 1 : 2
%         idxBehavior = event( 1, event( 2, : ) == beh );
%         idxBehavior = idxBehavior( idxBehavior >= 11 & idxBehavior <= size( data, 2 ) - 10 );
%         for n = 1 : length( idxBehavior )
%             act_pool{ 1, beh }( :, :, n ) = data( :, idxBehavior( n ) + [ -10 : 10 ] );
%         end
%         act_pool{ 2, beh } = median( act_pool{ 1, beh }, 3, 'omitnan' );
%         act_pool{ 1, beh } = mean( act_pool{ 1, beh }, 3, 'omitnan' );
%     end
%     m_data4 = act_pool;
%     clear act_pool beh idxBehavior n
%
%     % -------------------------------------------------------------------------
%
%     acths = acth_34;
%     acc_act = {};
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
%                         for beh = 1 : 2
%                             for iter = 1 : 30
%                                 idxBehavior = event( 1, event( 2, : ) == beh );
%                                 idxRandom = randperm( size( data, 2 ), length( idxBehavior ) );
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
%                                 acc_act{ m1, m2 }{ h, k }( beh, iter ) = mean( acc, 1, 'omitnan' );
%                             end
%                         end
%
%                         % -----------------------------------------------------
%
%                         act_pool = cell( 1, 2 );
%                         for beh = 1 : 2
%                             idxBehavior = event( 1, event( 2, : ) == beh );
%                             idxBehavior = idxBehavior( idxBehavior >= 11 & idxBehavior <= size( data, 2 ) - 10 );
%                             for n = 1 : length( idxBehavior )
%                                 act_pool{ 1, beh }( :, :, n ) = actt( :, idxBehavior( n ) + [ -10 : 10 ] );
%                             end
%                             act_pool{ 2, beh } = median( act_pool{ 1, beh }, 3, 'omitnan' );
%                             act_pool{ 1, beh } = mean( act_pool{ 1, beh }, 3, 'omitnan' );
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
%     m_act_34 = m_act;
%     clear acths acc_act m_act
%     clear acth m1 m2 h k actt
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%     clear act_pool beh idxBehavior n
%
%     % -------------------------------------------------------------------------
%
%     save( [ 'Storage_EEG_Parkinson_HSM_Eval_1', fname( 27 : end ) ], ...
%         'event_1', 'event_2', 'event_3', 'event_4', ...
%         'acc_data1', 'm_data1', ...
%         'acc_data2', 'm_data2', ...
%         'acc_data3', 'm_data3', ...
%         'acc_data4', 'm_data4', ...
%         'acc_act_31', 'm_act_31', ...
%         'acc_act_32', 'm_act_32', ...
%         'acc_act_33', 'm_act_33', ...
%         'acc_act_34', 'm_act_34', ...
%         '-v7.3' )
%
%     clear data event
%     clear acc_data1 m_data1 acc_data2 m_data2 acc_data3 m_data3 acc_data4 m_data4 acc_act_31 m_act_31 acc_act_32 m_act_32 acc_act_33 m_act_33 acc_act_34 m_act_34
%     clear acth_31 acth_32 acth_33 acth_34
%     clear event_1 event_2 event_3 event_4 data_1 data_2 data_3 data_4
%     clear fname fname0
%
%     disp( [ 'HSM_Eval 1: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
%
% end; clear fn
%
% clear flist flist0
%

%% Prepare, EEG Parkinson for 2-data
%
% flist = dir( 'Storage_EEG_Parkinson_Data*.mat' );
%
% pks_data_1 = [];
% pks_data_2 = [];
% pks_data_3 = [];
% pks_data_4 = [];
% L_fn_1 = [];
% L_fn_2 = [];
% L_fn_3 = [];
% L_fn_4 = [];
% for fn = 1 : size( flist, 1 )
%
%     fname = flist( fn, 1 ).name;
%
%     load( fname )
%
%     % -------------------------------------------------------------------------
%
%     half_width = 2;
%
%     mdata_1 = mean( data_1, 1 );
%     mdata_2 = mean( data_2, 1 );
%     mdata_3 = mean( data_3, 1 );
%     mdata_4 = mean( data_4, 1 );
%     smdata_1 = movmean( mdata_1, 2 * half_width + 1 );
%     smdata_2 = movmean( mdata_2, 2 * half_width + 1 );
%     smdata_3 = movmean( mdata_3, 2 * half_width + 1 );
%     smdata_4 = movmean( mdata_4, 2 * half_width + 1 );
%     [ pks_1p, locs_1p ] = findpeaks( smdata_1, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_1n, locs_1n ] = findpeaks( -smdata_1, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_2p, locs_2p ] = findpeaks( smdata_2, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_2n, locs_2n ] = findpeaks( -smdata_2, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_3p, locs_3p ] = findpeaks( smdata_3, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_3n, locs_3n ] = findpeaks( -smdata_3, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_4p, locs_4p ] = findpeaks( smdata_4, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_4n, locs_4n ] = findpeaks( -smdata_4, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%
%     pks_data_1 = [ pks_data_1, data_1( :, locs_1p ) ];
%     pks_data_2 = [ pks_data_2, data_2( :, locs_2p ) ];
%     pks_data_3 = [ pks_data_3, data_3( :, locs_3p ) ];
%     pks_data_4 = [ pks_data_4, data_4( :, locs_4p ) ];
%     L_fn_1( fn, 1 ) = length( locs_1p );
%     L_fn_2( fn, 1 ) = length( locs_2p );
%     L_fn_3( fn, 1 ) = length( locs_3p );
%     L_fn_4( fn, 1 ) = length( locs_4p );
%     clear half_width mdata_1 mdata_2 mdata_3 mdata_4 smdata_1 smdata_2 smdata_3 smdata_4 pks_1p pks_1n pks_2p pks_2n pks_3p pks_3n pks_4p pks_4n locs_1p locs_1n locs_2p locs_2n locs_3p locs_3n locs_4p locs_4n
%
%     clear data_1 data_2 data_3 data_4
%     clear fname
%
% end; clear fn
%
% cum_L_fn_1 = cumsum( L_fn_1 );
% cum_L_fn_2 = cumsum( L_fn_2 );
% cum_L_fn_3 = cumsum( L_fn_3 );
% cum_L_fn_4 = cumsum( L_fn_4 );
%
% k_C = 4;
%
% data = pks_data_1;
% cum_L_fn = cum_L_fn_1;
% coact = {};
% [ idx, C ] = kmeans( transpose( data ), k_C, 'MaxIter', 1000 );
% coact{ 1, 1 } = C;
% coact{ 2, 1 } = {};
% for fn = 1 : length( cum_L_fn )
%     if fn == 1
%         coact{ 2, 1 }{ fn, 1 } = idx( 1 : cum_L_fn( fn ) );
%     else
%         coact{ 2, 1 }{ fn, 1 } = idx( cum_L_fn( fn - 1 ) + 1 : cum_L_fn( fn ) );
%     end
% end; clear fn
% coact_1 = coact;
%
% data = pks_data_2;
% cum_L_fn = cum_L_fn_2;
% coact = {};
% [ idx, C ] = kmeans( transpose( data ), k_C, 'MaxIter', 1000 );
% coact{ 1, 1 } = C;
% coact{ 2, 1 } = {};
% for fn = 1 : length( cum_L_fn )
%     if fn == 1
%         coact{ 2, 1 }{ fn, 1 } = idx( 1 : cum_L_fn( fn ) );
%     else
%         coact{ 2, 1 }{ fn, 1 } = idx( cum_L_fn( fn - 1 ) + 1 : cum_L_fn( fn ) );
%     end
% end; clear fn
% coact_2 = coact;
%
% data = pks_data_3;
% cum_L_fn = cum_L_fn_3;
% coact = {};
% [ idx, C ] = kmeans( transpose( data ), k_C, 'MaxIter', 1000 );
% coact{ 1, 1 } = C;
% coact{ 2, 1 } = {};
% for fn = 1 : length( cum_L_fn )
%     if fn == 1
%         coact{ 2, 1 }{ fn, 1 } = idx( 1 : cum_L_fn( fn ) );
%     else
%         coact{ 2, 1 }{ fn, 1 } = idx( cum_L_fn( fn - 1 ) + 1 : cum_L_fn( fn ) );
%     end
% end; clear fn
% coact_3 = coact;
%
% data = pks_data_4;
% cum_L_fn = cum_L_fn_4;
% coact = {};
% [ idx, C ] = kmeans( transpose( data ), k_C, 'MaxIter', 1000 );
% coact{ 1, 1 } = C;
% coact{ 2, 1 } = {};
% for fn = 1 : length( cum_L_fn )
%     if fn == 1
%         coact{ 2, 1 }{ fn, 1 } = idx( 1 : cum_L_fn( fn ) );
%     else
%         coact{ 2, 1 }{ fn, 1 } = idx( cum_L_fn( fn - 1 ) + 1 : cum_L_fn( fn ) );
%     end
% end; clear fn
% coact_4 = coact;
%
% save( [ 'Storage_EEG_Parkinson_HSM_Prep_Center_2.mat' ], 'k_C', 'coact_1', 'coact_2', 'coact_3', 'coact_4' )
%

%% Evaluate, EEG Parkinson for 2-data
%
% load( 'Storage_EEG_Parkinson_HSM_Prep_Center_2.mat' )
%
% flist = dir( 'Storage_EEG_Parkinson_Data*.mat' );
% flist0 = dir( 'Storage_EEG_Parkinson_HSM_Process_1*.mat' );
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
%     half_width = 2;
%
%     mdata_1 = mean( data_1, 1 );
%     mdata_2 = mean( data_2, 1 );
%     mdata_3 = mean( data_3, 1 );
%     mdata_4 = mean( data_4, 1 );
%     smdata_1 = movmean( mdata_1, 2 * half_width + 1 );
%     smdata_2 = movmean( mdata_2, 2 * half_width + 1 );
%     smdata_3 = movmean( mdata_3, 2 * half_width + 1 );
%     smdata_4 = movmean( mdata_4, 2 * half_width + 1 );
%     [ pks_1p, locs_1p ] = findpeaks( smdata_1, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_1n, locs_1n ] = findpeaks( -smdata_1, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_2p, locs_2p ] = findpeaks( smdata_2, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_2n, locs_2n ] = findpeaks( -smdata_2, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_3p, locs_3p ] = findpeaks( smdata_3, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_3n, locs_3n ] = findpeaks( -smdata_3, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_4p, locs_4p ] = findpeaks( smdata_4, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_4n, locs_4n ] = findpeaks( -smdata_4, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%
%     event_1 = [];
%     event_2 = [];
%     event_3 = [];
%     event_4 = [];
%     for k = 1 : k_C
%         event_1 = [ event_1, [ locs_1p( coact_1{ 2, 1 }{ fn, 1 } == k ); k * ones( 1, sum( ( coact_1{ 2, 1 }{ fn, 1 } == k ), 1 ) ) ] ];
%         event_2 = [ event_2, [ locs_2p( coact_2{ 2, 1 }{ fn, 1 } == k ); k * ones( 1, sum( ( coact_2{ 2, 1 }{ fn, 1 } == k ), 1 ) ) ] ];
%         event_3 = [ event_3, [ locs_3p( coact_3{ 2, 1 }{ fn, 1 } == k ); k * ones( 1, sum( ( coact_3{ 2, 1 }{ fn, 1 } == k ), 1 ) ) ] ];
%         event_4 = [ event_4, [ locs_4p( coact_4{ 2, 1 }{ fn, 1 } == k ); k * ones( 1, sum( ( coact_4{ 2, 1 }{ fn, 1 } == k ), 1 ) ) ] ];
%     end; clear k
%     event_1 = [ event_1, [ locs_1n; ( k_C + 1 ) * ones( 1, length( locs_1n ) ) ] ];
%     event_2 = [ event_2, [ locs_2n; ( k_C + 1 ) * ones( 1, length( locs_2n ) ) ] ];
%     event_3 = [ event_3, [ locs_3n; ( k_C + 1 ) * ones( 1, length( locs_3n ) ) ] ];
%     event_4 = [ event_4, [ locs_4n; ( k_C + 1 ) * ones( 1, length( locs_4n ) ) ] ];
%     [ ~, sort_idx_1 ] = sort( event_1( 1, : ) );
%     [ ~, sort_idx_2 ] = sort( event_2( 1, : ) );
%     [ ~, sort_idx_3 ] = sort( event_3( 1, : ) );
%     [ ~, sort_idx_4 ] = sort( event_4( 1, : ) );
%     event_1 = event_1( :, sort_idx_1 );
%     event_2 = event_2( :, sort_idx_2 );
%     event_3 = event_3( :, sort_idx_3 );
%     event_4 = event_4( :, sort_idx_4 );
%     clear half_width mdata_1 mdata_2 mdata_3 mdata_4 smdata_1 smdata_2 smdata_3 smdata_4 pks_1p pks_1n pks_2p pks_2n pks_3p pks_3n pks_4p pks_4n locs_1p locs_1n locs_2p locs_2n locs_3p locs_3n locs_4p locs_4n sort_idx_1 sort_idx_2 sort_idx_3 sort_idx_4
%
%     % -------------------------------------------------------------------------
%
%     data = data_1;
%     event = event_1;
%
%     % -------------------------------------------------------------------------
%
%     for beh = 1 : k_C + 1
%         for iter = 1 : 30
%             idxBehavior = event( 1, event( 2, : ) == beh );
%             idxRandom = randperm( size( data, 2 ), length( idxBehavior ) );
%             idxBehavior = idxBehavior( randperm( length( idxBehavior ) ) );
%             idxRandom = idxRandom( randperm( length( idxRandom ) ) );
%             idxBehavior_Tr = idxBehavior( 1 : round( length( idxBehavior ) / 2 ) );
%             idxBehavior_Te = idxBehavior( ( round( length( idxBehavior ) / 2 ) + 1 : end ) );
%             idxRandom_Tr = idxRandom( 1 : round( length( idxRandom ) / 2 ) );
%             idxRandom_Te = idxRandom( ( round( length( idxRandom ) / 2 ) + 1 : end ) );
%
%             idx_Tr = [ 1 * ones( length( idxBehavior_Tr ), 1 ); 2 * ones( length( idxRandom_Tr ), 1 ) ];
%             idx_Te = [ 1 * ones( length( idxBehavior_Te ), 1 ); 2 * ones( length( idxRandom_Te ), 1 ) ];
%             data_Tr = transpose( data( :, [ idxBehavior_Tr, idxRandom_Tr ] ) );
%             data_Te = transpose( data( :, [ idxBehavior_Te, idxRandom_Te ] ) );
%             Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%             idx_out = predict( Mdl, data_Te );
%             acc = idx_out == idx_Te;
%             acc_data1( beh, iter ) = mean( acc, 1, 'omitnan' );
%         end
%     end
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%
%     % -------------------------------------------------------------------------
%
%     act_pool = cell( 1, k_C + 1 );
%     for beh = 1 : k_C + 1
%         idxBehavior = event( 1, event( 2, : ) == beh );
%         idxBehavior = idxBehavior( idxBehavior >= 11 & idxBehavior <= size( data, 2 ) - 10 );
%         for n = 1 : length( idxBehavior )
%             act_pool{ 1, beh }( :, :, n ) = data( :, idxBehavior( n ) + [ -10 : 10 ] );
%         end
%         act_pool{ 2, beh } = median( act_pool{ 1, beh }, 3, 'omitnan' );
%         act_pool{ 1, beh } = mean( act_pool{ 1, beh }, 3, 'omitnan' );
%     end
%     m_data1 = act_pool;
%     clear act_pool beh idxBehavior n
%
%     % -------------------------------------------------------------------------
%
%     acths = acth_31;
%     acc_act = {};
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
%                         for beh = 1 : k_C + 1
%                             for iter = 1 : 30
%                                 idxBehavior = event( 1, event( 2, : ) == beh );
%                                 idxRandom = randperm( size( data, 2 ), length( idxBehavior ) );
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
%                                 acc_act{ m1, m2 }{ h, k }( beh, iter ) = mean( acc, 1, 'omitnan' );
%                             end
%                         end
%
%                         % -----------------------------------------------------
%
%                         act_pool = cell( 1, k_C + 1 );
%                         for beh = 1 : k_C + 1
%                             idxBehavior = event( 1, event( 2, : ) == beh );
%                             idxBehavior = idxBehavior( idxBehavior >= 11 & idxBehavior <= size( data, 2 ) - 10 );
%                             for n = 1 : length( idxBehavior )
%                                 act_pool{ 1, beh }( :, :, n ) = actt( :, idxBehavior( n ) + [ -10 : 10 ] );
%                             end
%                             act_pool{ 2, beh } = median( act_pool{ 1, beh }, 3, 'omitnan' );
%                             act_pool{ 1, beh } = mean( act_pool{ 1, beh }, 3, 'omitnan' );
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
%     m_act_31 = m_act;
%     clear acths acc_act m_act
%     clear acth m1 m2 h k actt
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%     clear act_pool beh idxBehavior n
%
%     % -------------------------------------------------------------------------
%
%     data = data_2;
%     event = event_2;
%
%     % -------------------------------------------------------------------------
%
%     for beh = 1 : k_C + 1
%         for iter = 1 : 30
%             idxBehavior = event( 1, event( 2, : ) == beh );
%             idxRandom = randperm( size( data, 2 ), length( idxBehavior ) );
%             idxBehavior = idxBehavior( randperm( length( idxBehavior ) ) );
%             idxRandom = idxRandom( randperm( length( idxRandom ) ) );
%             idxBehavior_Tr = idxBehavior( 1 : round( length( idxBehavior ) / 2 ) );
%             idxBehavior_Te = idxBehavior( ( round( length( idxBehavior ) / 2 ) + 1 : end ) );
%             idxRandom_Tr = idxRandom( 1 : round( length( idxRandom ) / 2 ) );
%             idxRandom_Te = idxRandom( ( round( length( idxRandom ) / 2 ) + 1 : end ) );
%
%             idx_Tr = [ 1 * ones( length( idxBehavior_Tr ), 1 ); 2 * ones( length( idxRandom_Tr ), 1 ) ];
%             idx_Te = [ 1 * ones( length( idxBehavior_Te ), 1 ); 2 * ones( length( idxRandom_Te ), 1 ) ];
%             data_Tr = transpose( data( :, [ idxBehavior_Tr, idxRandom_Tr ] ) );
%             data_Te = transpose( data( :, [ idxBehavior_Te, idxRandom_Te ] ) );
%             Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%             idx_out = predict( Mdl, data_Te );
%             acc = idx_out == idx_Te;
%             acc_data2( beh, iter ) = mean( acc, 1, 'omitnan' );
%         end
%     end
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%
%     % -------------------------------------------------------------------------
%
%     act_pool = cell( 1, k_C + 1 );
%     for beh = 1 : k_C + 1
%         idxBehavior = event( 1, event( 2, : ) == beh );
%         idxBehavior = idxBehavior( idxBehavior >= 11 & idxBehavior <= size( data, 2 ) - 10 );
%         for n = 1 : length( idxBehavior )
%             act_pool{ 1, beh }( :, :, n ) = data( :, idxBehavior( n ) + [ -10 : 10 ] );
%         end
%         act_pool{ 2, beh } = median( act_pool{ 1, beh }, 3, 'omitnan' );
%         act_pool{ 1, beh } = mean( act_pool{ 1, beh }, 3, 'omitnan' );
%     end
%     m_data2 = act_pool;
%     clear act_pool beh idxBehavior n
%
%     % -------------------------------------------------------------------------
%
%     acths = acth_32;
%     acc_act = {};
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
%                         for beh = 1 : k_C + 1
%                             for iter = 1 : 30
%                                 idxBehavior = event( 1, event( 2, : ) == beh );
%                                 idxRandom = randperm( size( data, 2 ), length( idxBehavior ) );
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
%                                 acc_act{ m1, m2 }{ h, k }( beh, iter ) = mean( acc, 1, 'omitnan' );
%                             end
%                         end
%
%                         % -----------------------------------------------------
%
%                         act_pool = cell( 1, k_C + 1 );
%                         for beh = 1 : k_C + 1
%                             idxBehavior = event( 1, event( 2, : ) == beh );
%                             idxBehavior = idxBehavior( idxBehavior >= 11 & idxBehavior <= size( data, 2 ) - 10 );
%                             for n = 1 : length( idxBehavior )
%                                 act_pool{ 1, beh }( :, :, n ) = actt( :, idxBehavior( n ) + [ -10 : 10 ] );
%                             end
%                             act_pool{ 2, beh } = median( act_pool{ 1, beh }, 3, 'omitnan' );
%                             act_pool{ 1, beh } = mean( act_pool{ 1, beh }, 3, 'omitnan' );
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
%     m_act_32 = m_act;
%     clear acths acc_act m_act
%     clear acth m1 m2 h k actt
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%     clear act_pool beh idxBehavior n
%
%     % -------------------------------------------------------------------------
%
%     data = data_3;
%     event = event_3;
%
%     % -------------------------------------------------------------------------
%
%     for beh = 1 : k_C + 1
%         for iter = 1 : 30
%             idxBehavior = event( 1, event( 2, : ) == beh );
%             idxRandom = randperm( size( data, 2 ), length( idxBehavior ) );
%             idxBehavior = idxBehavior( randperm( length( idxBehavior ) ) );
%             idxRandom = idxRandom( randperm( length( idxRandom ) ) );
%             idxBehavior_Tr = idxBehavior( 1 : round( length( idxBehavior ) / 2 ) );
%             idxBehavior_Te = idxBehavior( ( round( length( idxBehavior ) / 2 ) + 1 : end ) );
%             idxRandom_Tr = idxRandom( 1 : round( length( idxRandom ) / 2 ) );
%             idxRandom_Te = idxRandom( ( round( length( idxRandom ) / 2 ) + 1 : end ) );
%
%             idx_Tr = [ 1 * ones( length( idxBehavior_Tr ), 1 ); 2 * ones( length( idxRandom_Tr ), 1 ) ];
%             idx_Te = [ 1 * ones( length( idxBehavior_Te ), 1 ); 2 * ones( length( idxRandom_Te ), 1 ) ];
%             data_Tr = transpose( data( :, [ idxBehavior_Tr, idxRandom_Tr ] ) );
%             data_Te = transpose( data( :, [ idxBehavior_Te, idxRandom_Te ] ) );
%             Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%             idx_out = predict( Mdl, data_Te );
%             acc = idx_out == idx_Te;
%             acc_data3( beh, iter ) = mean( acc, 1, 'omitnan' );
%         end
%     end
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%
%     % -------------------------------------------------------------------------
%
%     act_pool = cell( 1, k_C + 1 );
%     for beh = 1 : k_C + 1
%         idxBehavior = event( 1, event( 2, : ) == beh );
%         idxBehavior = idxBehavior( idxBehavior >= 11 & idxBehavior <= size( data, 2 ) - 10 );
%         for n = 1 : length( idxBehavior )
%             act_pool{ 1, beh }( :, :, n ) = data( :, idxBehavior( n ) + [ -10 : 10 ] );
%         end
%         act_pool{ 2, beh } = median( act_pool{ 1, beh }, 3, 'omitnan' );
%         act_pool{ 1, beh } = mean( act_pool{ 1, beh }, 3, 'omitnan' );
%     end
%     m_data3 = act_pool;
%     clear act_pool beh idxBehavior n
%
%     % -------------------------------------------------------------------------
%
%     acths = acth_33;
%     acc_act = {};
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
%                         for beh = 1 : k_C + 1
%                             for iter = 1 : 30
%                                 idxBehavior = event( 1, event( 2, : ) == beh );
%                                 idxRandom = randperm( size( data, 2 ), length( idxBehavior ) );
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
%                                 acc_act{ m1, m2 }{ h, k }( beh, iter ) = mean( acc, 1, 'omitnan' );
%                             end
%                         end
%
%                         % -----------------------------------------------------
%
%                         act_pool = cell( 1, k_C + 1 );
%                         for beh = 1 : k_C + 1
%                             idxBehavior = event( 1, event( 2, : ) == beh );
%                             idxBehavior = idxBehavior( idxBehavior >= 11 & idxBehavior <= size( data, 2 ) - 10 );
%                             for n = 1 : length( idxBehavior )
%                                 act_pool{ 1, beh }( :, :, n ) = actt( :, idxBehavior( n ) + [ -10 : 10 ] );
%                             end
%                             act_pool{ 2, beh } = median( act_pool{ 1, beh }, 3, 'omitnan' );
%                             act_pool{ 1, beh } = mean( act_pool{ 1, beh }, 3, 'omitnan' );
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
%     m_act_33 = m_act;
%     clear acths acc_act m_act
%     clear acth m1 m2 h k actt
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%     clear act_pool beh idxBehavior n
%
%     % -------------------------------------------------------------------------
%
%     data = data_4;
%     event = event_4;
%
%     % -------------------------------------------------------------------------
%
%     for beh = 1 : k_C + 1
%         for iter = 1 : 30
%             idxBehavior = event( 1, event( 2, : ) == beh );
%             idxRandom = randperm( size( data, 2 ), length( idxBehavior ) );
%             idxBehavior = idxBehavior( randperm( length( idxBehavior ) ) );
%             idxRandom = idxRandom( randperm( length( idxRandom ) ) );
%             idxBehavior_Tr = idxBehavior( 1 : round( length( idxBehavior ) / 2 ) );
%             idxBehavior_Te = idxBehavior( ( round( length( idxBehavior ) / 2 ) + 1 : end ) );
%             idxRandom_Tr = idxRandom( 1 : round( length( idxRandom ) / 2 ) );
%             idxRandom_Te = idxRandom( ( round( length( idxRandom ) / 2 ) + 1 : end ) );
%
%             idx_Tr = [ 1 * ones( length( idxBehavior_Tr ), 1 ); 2 * ones( length( idxRandom_Tr ), 1 ) ];
%             idx_Te = [ 1 * ones( length( idxBehavior_Te ), 1 ); 2 * ones( length( idxRandom_Te ), 1 ) ];
%             data_Tr = transpose( data( :, [ idxBehavior_Tr, idxRandom_Tr ] ) );
%             data_Te = transpose( data( :, [ idxBehavior_Te, idxRandom_Te ] ) );
%             Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%             idx_out = predict( Mdl, data_Te );
%             acc = idx_out == idx_Te;
%             acc_data4( beh, iter ) = mean( acc, 1, 'omitnan' );
%         end
%     end
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%
%     % -------------------------------------------------------------------------
%
%     act_pool = cell( 1, k_C + 1 );
%     for beh = 1 : k_C + 1
%         idxBehavior = event( 1, event( 2, : ) == beh );
%         idxBehavior = idxBehavior( idxBehavior >= 11 & idxBehavior <= size( data, 2 ) - 10 );
%         for n = 1 : length( idxBehavior )
%             act_pool{ 1, beh }( :, :, n ) = data( :, idxBehavior( n ) + [ -10 : 10 ] );
%         end
%         act_pool{ 2, beh } = median( act_pool{ 1, beh }, 3, 'omitnan' );
%         act_pool{ 1, beh } = mean( act_pool{ 1, beh }, 3, 'omitnan' );
%     end
%     m_data4 = act_pool;
%     clear act_pool beh idxBehavior n
%
%     % -------------------------------------------------------------------------
%
%     acths = acth_34;
%     acc_act = {};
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
%                         for beh = 1 : k_C + 1
%                             for iter = 1 : 30
%                                 idxBehavior = event( 1, event( 2, : ) == beh );
%                                 idxRandom = randperm( size( data, 2 ), length( idxBehavior ) );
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
%                                 acc_act{ m1, m2 }{ h, k }( beh, iter ) = mean( acc, 1, 'omitnan' );
%                             end
%                         end
%
%                         % -----------------------------------------------------
%
%                         act_pool = cell( 1, k_C + 1 );
%                         for beh = 1 : k_C + 1
%                             idxBehavior = event( 1, event( 2, : ) == beh );
%                             idxBehavior = idxBehavior( idxBehavior >= 11 & idxBehavior <= size( data, 2 ) - 10 );
%                             for n = 1 : length( idxBehavior )
%                                 act_pool{ 1, beh }( :, :, n ) = actt( :, idxBehavior( n ) + [ -10 : 10 ] );
%                             end
%                             act_pool{ 2, beh } = median( act_pool{ 1, beh }, 3, 'omitnan' );
%                             act_pool{ 1, beh } = mean( act_pool{ 1, beh }, 3, 'omitnan' );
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
%     m_act_34 = m_act;
%     clear acths acc_act m_act
%     clear acth m1 m2 h k actt
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%     clear act_pool beh idxBehavior n
%
%     % -------------------------------------------------------------------------
%
%     save( [ 'Storage_EEG_Parkinson_HSM_Eval_2', fname( 27 : end ) ], ...
%         'event_1', 'event_2', 'event_3', 'event_4', ...
%         'acc_data1', 'm_data1', ...
%         'acc_data2', 'm_data2', ...
%         'acc_data3', 'm_data3', ...
%         'acc_data4', 'm_data4', ...
%         'acc_act_31', 'm_act_31', ...
%         'acc_act_32', 'm_act_32', ...
%         'acc_act_33', 'm_act_33', ...
%         'acc_act_34', 'm_act_34', ...
%         '-v7.3' )
%
%     clear data event
%     clear acc_data1 m_data1 acc_data2 m_data2 acc_data3 m_data3 acc_data4 m_data4 acc_act_31 m_act_31 acc_act_32 m_act_32 acc_act_33 m_act_33 acc_act_34 m_act_34
%     clear acth_31 acth_32 acth_33 acth_34
%     clear event_1 event_2 event_3 event_4 data_1 data_2 data_3 data_4
%     clear fname fname0
%
%     disp( [ 'HSM_Eval 2: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
%
% end; clear fn
%
% clear flist flist0
%
