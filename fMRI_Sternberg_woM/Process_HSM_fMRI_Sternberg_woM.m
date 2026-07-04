% Process_Hierarchy_of_Supported_Modules
% fMRI_Sternberg_woM
clear; close all; clc



%% Make, Data for fMRI Sternberg
%
% atlas_networks = importdata( 'schaefer200x7CommunityAffiliation.1D' );
%
% flist = dir( 'parcel_*.mat' );
%
% for fn = 1 : size( flist, 1 )
%
%     fname = flist( fn ).name;
%
%     load( fname )
%
%     nBins = 20;
%
%     data = data_all{ 1, 1 };
%     edges = SD_getEdges( data, nBins );
%     data = SD_getStates( data, edges );
%     data = data ./ nBins;
%     data_1st = data;
%
%     data = data_all{ 1, 2 };
%     edges = SD_getEdges( data, nBins );
%     data = SD_getStates( data, edges );
%     data = data ./ nBins;
%     data_2nd = data;
%
%     data = [ data_1st, data_2nd ];
%
%     % chs1 = find( ( atlas_networks == 1 | atlas_networks == 2 | atlas_networks == 3 | atlas_networks == 4 ) & ~all( data( :, 1 : 400 ) == 1, 2 ) & ~all( data( :, 401 : 800 ) == 1, 2 ) & ~all( isnan( data( :, 1 : 400 ) ), 2 ) & ~all( isnan( data( :, 401 : 800 ) ), 2 ) );
%     % chs2 = find( ( atlas_networks == 5 | atlas_networks == 6 | atlas_networks == 7 ) & ~all( data( :, 1 : 400 ) == 1, 2 ) & ~all( data( :, 401 : 800 ) == 1, 2 ) & ~all( isnan( data( :, 1 : 400 ) ), 2 ) & ~all( isnan( data( :, 401 : 800 ) ), 2 ) );
%     chs1 = find( ( atlas_networks == 1 | atlas_networks == 2 ) & ~all( data( :, 1 : size( data_1st, 2 ) ) == 1, 2 ) & ~all( data( :, 401 : 800 ) == 1, 2 ) & ~all( isnan( data( :, 1 : 400 ) ), 2 ) & ~all( isnan( data( :, size( data_1st, 2 ) + 1 : end ) ), 2 ) );
%     chs2 = find( ( atlas_networks == 6 | atlas_networks == 7 ) & ~all( data( :, 1 : size( data_1st, 2 ) ) == 1, 2 ) & ~all( data( :, 401 : 800 ) == 1, 2 ) & ~all( isnan( data( :, 1 : 400 ) ), 2 ) & ~all( isnan( data( :, size( data_1st, 2 ) + 1 : end ) ), 2 ) );
%
%     data_1 = data( chs1, : );
%     data_2 = data( chs2, : );
%
%     event_all{ 1, 2 }( 1, : ) = event_all{ 1, 2 }( 1, : ) + size( data_all{ 1, 1 }, 2 );
%     event = [ event_all{ 1, 1 }, event_all{ 1, 2 } ];
%
%     % -------------------------------------------------------------------------
%
%     save( [ 'Storage_fMRI_Sternberg_Data', fname( 10 : end ) ], ...
%         'event', 'data', 'data_1', 'data_2', 'chs1', 'chs2', ...
%         '-v7.3' )
%
%     clear event data data_1 data_2 chs1 chs2
%     clear nBins edges data_1st data_2nd
%     clear data_all event_all
%     clear fname
%
%     disp( [ 'Data: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
%
% end; clear fn
%
% clear flist
%
% clear atlas_networks
%

%% Generate, initial HSM for fMRI Sternberg
%
% flist = dir( 'Storage_fMRI_Sternberg_Data*.mat' );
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
%     vars.N_inputs = [ size( data, 1 ) ];% numbers of input units, (1) X (N), where N represent the number of modality.
%     vars = HSM_defaultStr( vars );
%     vars = HSM_initialize( vars );
%
%     vars_1 = vars;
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
%     save( [ 'Storage_fMRI_Sternberg_HSM_Initial', fname( 28 : end ) ], ...
%         'vars_1', 'vars_11', 'vars_12', ...
%         '-v7.3' )
%
%     clear vars_1 vars_11 vars_12
%     clear vars
%     clear event nBins_event data data_1 data_2 chs1 chs2
%     clear fname
%
%     disp( [ 'HSM Initial: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
%
% end; clear fn
%
% clear flist
%

%% Process, fMRI Sternberg for 1-data
% 
% flist = dir( 'Storage_fMRI_Sternberg_Data*.mat' );
% flist0 = dir( 'Storage_fMRI_Sternberg_HSM_Initial*.mat' );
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
%     vars = vars_1;
%     vars = HSM_defaultAct( vars );
%     vars.C_activation = repmat( vars.C_activation( 2 ), [ 1, 3 ] );
%     vars.C_recurrent_module = 0;
%     vars.C_recurrent_unit = 0;
% 
%     acth_3 = {};
% 
%     vars.learning = 'off';% 'on', 'off', or 'assign'.
%     [ vars, act ] = woM_process_GPU( vars, [ data ] );
% 
%     acth = HSM_split( vars, act );
%     acth_3{ 1, 1 } = acth;
% 
%     % -------------------------------------------------------------------------
% 
%     for iter_out = 1 : 1
% 
%         vars.learning = 'on';% 'on', 'off', or 'assign'.
%         for iter_in = 1 : 5 * 2 * 12
%             [ vars, ~ ] = woM_process_GPU( vars, [ data ] );
%         end
% 
%         vars.learning = 'off';% 'on', 'off', or 'assign'.
%         [ vars, act ] = woM_process_GPU( vars, [ data ] );
% 
%         acth = HSM_split( vars, act );
%         acth_3{ 1 + iter_out, 1 } = acth;
% 
%     end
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
%         for iter_in = 1 : 5 * 2 * 12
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
%         for iter_in = 1 : 5 * 2 * 12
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
%     save( [ 'Storage_fMRI_Sternberg_HSM_Process_1', fname( 28 : end ) ], ...
%         'acth_3', ...
%         'acth_31', ...
%         'acth_32', ...
%         '-v7.3' )
% 
%     clear acth_3 acth_31 acth_32
%     clear vars act acth iter_out iter_in
%     clear vars_1 vars_11 vars_12 vars_2 vars_211 vars_222 vars_212 vars_221
%     clear event nBins_event data data_1 data_2 chs1 chs2
%     clear fname fname0
% 
%     disp( [ 'HSM_Process 1: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
% 
% end; clear fn
% 
% clear flist flist0
% 

%% Evaluate, fMRI Sternberg for 1-data
%
% flist = dir( 'Storage_fMRI_Sternberg_Data*.mat' );
% flist0 = dir( 'Storage_fMRI_Sternberg_HSM_Process_1*.mat' );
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
%     learning_assign = zeros( 1, size( data, 2 ) );
%     for tr = 1 : size( event, 2 )
%         learning_assign( event( 1, tr ) + [ 0 : 8 ] ) = event( 2, tr );
%     end; clear tr
%     timeDomain = [ 0 : 8 ];
%
%     % -------------------------------------------------------------------------
%
%     t_learning_assign = learning_assign;
%     t_act = data;
%     t_act = t_act( :, learning_assign > 0 );
%     t_learning_assign = t_learning_assign( 1, learning_assign > 0 );
%     t_training = timeDomain >= 0 & timeDomain <= 8;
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
%     acc_data = mean( acc, 2, 'omitnan' );
%     clear t_training tt_act tt_learning_assign
%     clear idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc1 acc2 acc
%
%     % -------------------------------------------------------------------------
%
%     for beh = 1 : 4
%         for iter = 1 : 30
%             idxBehavior = find( learning_assign == beh );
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
%             acce_data( beh, iter ) = mean( acc, 1, 'omitnan' );
%         end
%     end
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%
%     % -------------------------------------------------------------------------
%
%     act_pool = cell( 1, 4 );
%     ct_pool = zeros( 1, 4 );
%     for n = 1 : length( t_act ) / length( timeDomain )
%         idx_seq = t_learning_assign( 1, ( n - 1 ) * length( timeDomain ) + 1 );
%         ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%         act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = t_act( :, ( n - 1 ) * length( timeDomain ) + [ 1 : length( timeDomain ) ] );
%     end
%     for seq = 1 : 4
%         act_pool{ 2, seq } = median( act_pool{ 1, seq }, 3, 'omitnan' );
%         act_pool{ 1, seq } = mean( act_pool{ 1, seq }, 3, 'omitnan' );
%     end
%     m_data = act_pool;
%     clear act_pool ct_pool n idx_seq seq t_learning_assign t_act
%
%     % -------------------------------------------------------------------------
%
%     acths = acth_3;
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
%                         t_training = timeDomain >= 0 & timeDomain <= 8;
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
%                         for beh = 1 : 4
%                             for iter = 1 : 30
%                                 idxBehavior = find( learning_assign == beh );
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
%                                 acce_act{ m1, m2 }{ h, k }( beh, iter ) = mean( acc, 1, 'omitnan' );
%                             end
%                         end
%                         clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%
%                         % -----------------------------------------------------
%
%                         act_pool = cell( 1, 4 );
%                         ct_pool = zeros( 1, 4 );
%                         for n = 1 : length( t_act ) / length( timeDomain )
%                             idx_seq = t_learning_assign( 1, ( n - 1 ) * length( timeDomain ) + 1 );
%                             ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%                             act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = t_act( :, ( n - 1 ) * length( timeDomain ) + [ 1 : length( timeDomain ) ] );
%                         end
%                         for seq = 1 : 4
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
%     acc_act_3 = acc_act;
%     acce_act_3 = acce_act;
%     m_act_3 = m_act;
%     clear acths acc_act acce_act m_act
%     clear acth m1 m2 h k actt
%     clear t_learning_assign t_act t_training tt_act tt_learning_assign
%     clear idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc1 acc2 acc
%     clear act_pool ct_pool n idx_seq seq
%
%     % -------------------------------------------------------------------------
%
%     t_learning_assign = learning_assign;
%     t_act = data_1;
%     t_act = t_act( :, learning_assign > 0 );
%     t_learning_assign = t_learning_assign( 1, learning_assign > 0 );
%     t_training = timeDomain >= 0 & timeDomain <= 8;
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
%     for beh = 1 : 4
%         for iter = 1 : 30
%             idxBehavior = find( learning_assign == beh );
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
%     act_pool = cell( 1, 4 );
%     ct_pool = zeros( 1, 4 );
%     for n = 1 : length( t_act ) / length( timeDomain )
%         idx_seq = t_learning_assign( 1, ( n - 1 ) * length( timeDomain ) + 1 );
%         ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%         act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = t_act( :, ( n - 1 ) * length( timeDomain ) + [ 1 : length( timeDomain ) ] );
%     end
%     for seq = 1 : 4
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
%                         t_training = timeDomain >= 0 & timeDomain <= 8;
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
%                         for beh = 1 : 4
%                             for iter = 1 : 30
%                                 idxBehavior = find( learning_assign == beh );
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
%                                 acce_act{ m1, m2 }{ h, k }( beh, iter ) = mean( acc, 1, 'omitnan' );
%                             end
%                         end
%                         clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%
%                         % -----------------------------------------------------
%
%                         act_pool = cell( 1, 4 );
%                         ct_pool = zeros( 1, 4 );
%                         for n = 1 : length( t_act ) / length( timeDomain )
%                             idx_seq = t_learning_assign( 1, ( n - 1 ) * length( timeDomain ) + 1 );
%                             ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%                             act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = t_act( :, ( n - 1 ) * length( timeDomain ) + [ 1 : length( timeDomain ) ] );
%                         end
%                         for seq = 1 : 4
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
%     t_training = timeDomain >= 0 & timeDomain <= 8;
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
%     for beh = 1 : 4
%         for iter = 1 : 30
%             idxBehavior = find( learning_assign == beh );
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
%     act_pool = cell( 1, 4 );
%     ct_pool = zeros( 1, 4 );
%     for n = 1 : length( t_act ) / length( timeDomain )
%         idx_seq = t_learning_assign( 1, ( n - 1 ) * length( timeDomain ) + 1 );
%         ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%         act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = t_act( :, ( n - 1 ) * length( timeDomain ) + [ 1 : length( timeDomain ) ] );
%     end
%     for seq = 1 : 4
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
%                         t_training = timeDomain >= 0 & timeDomain <= 8;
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
%                         for beh = 1 : 4
%                             for iter = 1 : 30
%                                 idxBehavior = find( learning_assign == beh );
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
%                                 acce_act{ m1, m2 }{ h, k }( beh, iter ) = mean( acc, 1, 'omitnan' );
%                             end
%                         end
%                         clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%
%                         % -----------------------------------------------------
%
%                         act_pool = cell( 1, 4 );
%                         ct_pool = zeros( 1, 4 );
%                         for n = 1 : length( t_act ) / length( timeDomain )
%                             idx_seq = t_learning_assign( 1, ( n - 1 ) * length( timeDomain ) + 1 );
%                             ct_pool( 1, idx_seq ) = ct_pool( 1, idx_seq ) + 1;
%                             act_pool{ 1, idx_seq }( :, :, ct_pool( 1, idx_seq ) ) = t_act( :, ( n - 1 ) * length( timeDomain ) + [ 1 : length( timeDomain ) ] );
%                         end
%                         for seq = 1 : 4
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
%     save( [ 'Storage_fMRI_Sternberg_HSM_Eval_1', fname( 28 : end ) ], ...
%         'acc_data', 'acce_data', 'm_data', ...
%         'acc_data1', 'acce_data1', 'm_data1', ...
%         'acc_data2', 'acce_data2', 'm_data2', ...
%         'acc_act_3', 'acce_act_3', 'm_act_3', ...
%         'acc_act_31', 'acce_act_31', 'm_act_31', ...
%         'acc_act_32', 'acce_act_32', 'm_act_32', ...
%         '-v7.3' )
%
%
%     clear learning_assign timeDomain
%     clear acc_data acce_data m_data acc_data1 acce_data1 m_data1 acc_data2 acce_data2 m_data2 acc_act_3 acce_act_3 m_act_3 acc_act_31 acce_act_31 m_act_31 acc_act_32 acce_act_32 m_act_32
%     clear acth_3 acth_31 acth_32
%     clear event data data_1 data_2 chs1 chs2
%     clear fname fname0
%
%     disp( [ 'HSM_Eval 1: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
%
% end; clear fn
%

%% Reproduce, fMRI Sternberg for 1-data
%
% flist = dir( 'Storage_fMRI_Sternberg_Data*.mat' );
% flist0 = dir( 'Storage_fMRI_Sternberg_HSM_Process_1*.mat' );
%
% ALL_data = [];
% ALL_data_1 = [];
% ALL_data_2 = [];
% ALL_act_3 = [];
% ALL_act_31 = [];
% ALL_act_32 = [];
% L_fn = [];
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
%     ALL_data = [ ALL_data, data ];
%     ALL_data_1 = [ ALL_data_1, data_1 ];
%     ALL_data_2 = [ ALL_data_2, data_2 ];
%     ALL_act_3 = [ ALL_act_3, acth_3{ 2, 1 }{ 1, 1 } ];
%     ALL_act_31 = [ ALL_act_31, acth_31{ 2, 1 }{ 1, 1 } ];
%     ALL_act_32 = [ ALL_act_32, acth_32{ 2, 1 }{ 1, 1 } ];
%     L_fn( fn, 1 ) = size( data_1, 2 );
%
%     % -------------------------------------------------------------------------
%
%     clear chs1 chs2
%     clear acth_3 acth_31 acth_32
%     clear event data data_1 data_2
%     clear fname fname0
%
%     disp( [ 'HSM_Repr 1: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
%
% end; clear fn
%
% clear flist flist0
%
% cum_L_fn = cumsum( L_fn );
%
% k_C = 5;
%
% data = ALL_data;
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
% coact_0 = coact;
%
% data = ALL_data_1;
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
% data = ALL_data_2;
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
% data = ALL_act_3;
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
% data = ALL_act_31;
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
% coact_31 = coact;
%
% data = ALL_act_32;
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
% coact_32 = coact;
%
% save( [ 'Storage_fMRI_Sternberg_HSM_Repr_Center_1.mat' ], 'k_C', 'coact_0', 'coact_1', 'coact_2', 'coact_3', 'coact_31', 'coact_32' )
%
% % -------------------------------------------------------------------------
% % -------------------------------------------------------------------------
% % -------------------------------------------------------------------------
%
% flist = dir( 'Storage_fMRI_Sternberg_Data*.mat' );
% load( 'Storage_fMRI_Sternberg_HSM_Repr_Center_1.mat' )
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     % -------------------------------------------------------------------------
% 
%     learning_assign = zeros( 1, size( data, 2 ) );
%     for tr = 1 : size( event, 2 )
%         learning_assign( event( 1, tr ) + [ 0 : 8 ] ) = event( 2, tr );
%     end; clear tr
% 
%     % -------------------------------------------------------------------------
% 
%     cluster_edges = [ 0.5 : 1 : k_C + 0.5 ];
%     cluster_means = [ 1 : k_C ];
% 
%     try
% 
%         idx_0 = coact_0{ 2, 1 }{ fn, 1 };
%         idx_1 = coact_1{ 2, 1 }{ fn, 1 };
%         idx_2 = coact_2{ 2, 1 }{ fn, 1 };
%         idx_3 = coact_3{ 2, 1 }{ fn, 1 };
%         idx_31 = coact_31{ 2, 1 }{ fn, 1 };
%         idx_32 = coact_32{ 2, 1 }{ fn, 1 };
% 
%         hist_idx_0 = histcounts( idx_0, cluster_edges );
%         hist_idx_1 = histcounts( idx_1, cluster_edges );
%         hist_idx_2 = histcounts( idx_2, cluster_edges );
%         hist_idx_3 = histcounts( idx_3, cluster_edges );
%         hist_idx_31 = histcounts( idx_31, cluster_edges );
%         hist_idx_32 = histcounts( idx_32, cluster_edges );
%         if ~isempty( find( hist_idx_0 == 0 ) ), error( 'There is an empty cluster!' ), end
%         if ~isempty( find( hist_idx_1 == 0 ) ), error( 'There is an empty cluster!' ), end
%         if ~isempty( find( hist_idx_2 == 0 ) ), error( 'There is an empty cluster!' ), end
%         if ~isempty( find( hist_idx_3 == 0 ) ), error( 'There is an empty cluster!' ), end
%         if ~isempty( find( hist_idx_31 == 0 ) ), error( 'There is an empty cluster!' ), end
%         if ~isempty( find( hist_idx_32 == 0 ) ), error( 'There is an empty cluster!' ), end
%         hist_cluster_0 = [];
%         hist_cluster_1 = [];
%         hist_cluster_2 = [];
%         hist_cluster_3 = [];
%         hist_cluster_31 = [];
%         hist_cluster_32 = [];
%         for tEvent = 1 : 4
%             idxEvent = find( learning_assign == tEvent );
%             hist_cluster_0( tEvent, : ) = histcounts( idx_0( idxEvent ), cluster_edges );
%             hist_cluster_1( tEvent, : ) = histcounts( idx_1( idxEvent ), cluster_edges );
%             hist_cluster_2( tEvent, : ) = histcounts( idx_2( idxEvent ), cluster_edges );
%             hist_cluster_3( tEvent, : ) = histcounts( idx_3( idxEvent ), cluster_edges );
%             hist_cluster_31( tEvent, : ) = histcounts( idx_31( idxEvent ), cluster_edges );
%             hist_cluster_32( tEvent, : ) = histcounts( idx_32( idxEvent ), cluster_edges );
%         end
%         prob_idx_0 = hist_idx_0 ./ mean( hist_idx_0, 2 );
%         prob_idx_1 = hist_idx_1 ./ mean( hist_idx_1, 2 );
%         prob_idx_2 = hist_idx_2 ./ mean( hist_idx_2, 2 );
%         prob_idx_3 = hist_idx_3 ./ mean( hist_idx_3, 2 );
%         prob_idx_31 = hist_idx_31 ./ mean( hist_idx_31, 2 );
%         prob_idx_32 = hist_idx_32 ./ mean( hist_idx_32, 2 );
%         prob_cluster_0 = hist_cluster_0 ./ mean( hist_cluster_0, 2 );
%         prob_cluster_1 = hist_cluster_1 ./ mean( hist_cluster_1, 2 );
%         prob_cluster_2 = hist_cluster_2 ./ mean( hist_cluster_2, 2 );
%         prob_cluster_3 = hist_cluster_3 ./ mean( hist_cluster_3, 2 );
%         prob_cluster_31 = hist_cluster_31 ./ mean( hist_cluster_31, 2 );
%         prob_cluster_32 = hist_cluster_32 ./ mean( hist_cluster_32, 2 );
%         dB_cluster_0 = 20 * log10( prob_cluster_0 ./ prob_idx_0 );
%         dB_cluster_1 = 20 * log10( prob_cluster_1 ./ prob_idx_1 );
%         dB_cluster_2 = 20 * log10( prob_cluster_2 ./ prob_idx_2 );
%         dB_cluster_3 = 20 * log10( prob_cluster_3 ./ prob_idx_3 );
%         dB_cluster_31 = 20 * log10( prob_cluster_31 ./ prob_idx_31 );
%         dB_cluster_32 = 20 * log10( prob_cluster_32 ./ prob_idx_32 );
% 
%     catch
% 
%         dB_cluster_0 = nan( 4, k_C );
%         dB_cluster_1 = nan( 4, k_C );
%         dB_cluster_2 = nan( 4, k_C );
%         dB_cluster_3 = nan( 4, k_C );
%         dB_cluster_31 = nan( 4, k_C );
%         dB_cluster_32 = nan( 4, k_C );
% 
%     end
% 
%     % -------------------------------------------------------------------------
% 
%     save( [ 'Storage_fMRI_Sternberg_HSM_Repr_1', fname( 28 : end ) ], ...
%         'cluster_edges', 'cluster_means', ...
%         'dB_cluster_0', 'dB_cluster_1', 'dB_cluster_2', 'dB_cluster_3', 'dB_cluster_31', 'dB_cluster_32', ...
%         '-v7.3' )
% 
%     clear hist_idx_0 hist_idx_1 hist_idx_2 hist_idx_3 hist_idx_31 hist_idx_32
%     clear hist_cluster_0 hist_cluster_1 hist_cluster_2 hist_cluster_3 hist_cluster_31 hist_cluster_32
%     clear tEvent idxEvent
%     clear prob_idx_0 prob_idx_1 prob_idx_2 prob_idx_3 prob_idx_31 prob_idx_32
%     clear prob_cluster_0 prob_cluster_1 prob_cluster_2 prob_cluster_3 prob_cluster_31 prob_cluster_32
%     clear dB_cluster_0 dB_cluster_1 dB_cluster_2 dB_cluster_3 dB_cluster_31 dB_cluster_32
%     clear cluster_edges cluster_means
%     clear idx_0 idx_1 idx_2 idx_3 idx_31 idx_32
%     clear chs1 chs2 nBins_event
%     clear event data data_1 data_2
%     clear fname
% 
%     disp( [ 'HSM_Repr 1: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
% 
% end; clear fn
% 
% clear k_C coact_0 coact_1 coact_2 coact_3 coact_31 coact_32
% clear flist
% 

%% Connectivity, fMRI Sternberg for 1-data
%
% flist = dir( 'Storage_fMRI_Sternberg_Data*.mat' );
% flist0 = dir( 'Storage_fMRI_Sternberg_HSM_Process_1*.mat' );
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
%     actt = data;
%     conn = ones( size( actt, 1 ), size( actt, 1 ) );
%     for ch1 = 1 : size( actt, 1 ) - 1
%         for ch2 = ch1 + 1 : size( actt, 1 )
%             conn( ch1, ch2 ) = corr( transpose( actt( ch1, : ) ), transpose( actt( ch2, : ) ) );
%             conn( ch2, ch1 ) = conn( ch1, ch2 );
%         end
%     end
%     conn_data = conn;
%     clear actt conn ch1 ch2
%
%     % -------------------------------------------------------------------------
%
%     acths = acth_3;
%     conns = {};
%     for m1 = 1 : size( acths, 1 )
%         for m2 = 1 : size( acths, 2 )
%             acth = acths{ m1, m2 };
%             for h = 1
%                 for k = 1 : size( acth, 2 )
%                     actt = acth{ h, k };
%                     if ~isempty( actt )
%
%                         % -----------------------------------------------------
%
%                         conn = ones( size( actt, 1 ), size( actt, 1 ) );
%                         for ch1 = 1 : size( actt, 1 ) - 1
%                             for ch2 = ch1 + 1 : size( actt, 1 )
%                                 conn( ch1, ch2 ) = corr( transpose( actt( ch1, : ) ), transpose( actt( ch2, : ) ) );
%                                 conn( ch2, ch1 ) = conn( ch1, ch2 );
%                             end
%                         end
%
%                         % -----------------------------------------------------
%
%                         conns{ m1, m2 }{ h, k } = conn;
%
%                         % -----------------------------------------------------
%
%                     end
%                 end
%             end
%         end
%     end
%     conn_3 = conns;
%     clear acths conns
%     clear acth m1 m2 h k actt
%     clear conn ch1 ch2
%
%     % -------------------------------------------------------------------------
%
%     actt = data_1;
%     conn = ones( size( actt, 1 ), size( actt, 1 ) );
%     for ch1 = 1 : size( actt, 1 ) - 1
%         for ch2 = ch1 + 1 : size( actt, 1 )
%             conn( ch1, ch2 ) = corr( transpose( actt( ch1, : ) ), transpose( actt( ch2, : ) ) );
%             conn( ch2, ch1 ) = conn( ch1, ch2 );
%         end
%     end
%     conn_data1 = conn;
%     clear actt conn ch1 ch2
%
%     % -------------------------------------------------------------------------
%
%     acths = acth_31;
%     conns = {};
%     for m1 = 1 : size( acths, 1 )
%         for m2 = 1 : size( acths, 2 )
%             acth = acths{ m1, m2 };
%             for h = 1
%                 for k = 1 : size( acth, 2 )
%                     actt = acth{ h, k };
%                     if ~isempty( actt )
%
%                         % -----------------------------------------------------
%
%                         conn = ones( size( actt, 1 ), size( actt, 1 ) );
%                         for ch1 = 1 : size( actt, 1 ) - 1
%                             for ch2 = ch1 + 1 : size( actt, 1 )
%                                 conn( ch1, ch2 ) = corr( transpose( actt( ch1, : ) ), transpose( actt( ch2, : ) ) );
%                                 conn( ch2, ch1 ) = conn( ch1, ch2 );
%                             end
%                         end
%
%                         % -----------------------------------------------------
%
%                         conns{ m1, m2 }{ h, k } = conn;
%
%                         % -----------------------------------------------------
%
%                     end
%                 end
%             end
%         end
%     end
%     conn_31 = conns;
%     clear acths conns
%     clear acth m1 m2 h k actt
%     clear conn ch1 ch2
%
%     % -------------------------------------------------------------------------
%
%     actt = data_2;
%     conn = ones( size( actt, 1 ), size( actt, 1 ) );
%     for ch1 = 1 : size( actt, 1 ) - 1
%         for ch2 = ch1 + 1 : size( actt, 1 )
%             conn( ch1, ch2 ) = corr( transpose( actt( ch1, : ) ), transpose( actt( ch2, : ) ) );
%             conn( ch2, ch1 ) = conn( ch1, ch2 );
%         end
%     end
%     conn_data2 = conn;
%     clear actt conn ch1 ch2
%
%     % -------------------------------------------------------------------------
%
%     acths = acth_32;
%     conns = {};
%     for m1 = 1 : size( acths, 1 )
%         for m2 = 1 : size( acths, 2 )
%             acth = acths{ m1, m2 };
%             for h = 1
%                 for k = 1 : size( acth, 2 )
%                     actt = acth{ h, k };
%                     if ~isempty( actt )
%
%                         % -----------------------------------------------------
%
%                         conn = ones( size( actt, 1 ), size( actt, 1 ) );
%                         for ch1 = 1 : size( actt, 1 ) - 1
%                             for ch2 = ch1 + 1 : size( actt, 1 )
%                                 conn( ch1, ch2 ) = corr( transpose( actt( ch1, : ) ), transpose( actt( ch2, : ) ) );
%                                 conn( ch2, ch1 ) = conn( ch1, ch2 );
%                             end
%                         end
%
%                         % -----------------------------------------------------
%
%                         conns{ m1, m2 }{ h, k } = conn;
%
%                         % -----------------------------------------------------
%
%                     end
%                 end
%             end
%         end
%     end
%     conn_32 = conns;
%     clear acths conns
%     clear acth m1 m2 h k actt
%     clear conn ch1 ch2
%
%     % -------------------------------------------------------------------------
%
%     actt = [ data_1; data_2 ];
%     conn = ones( size( actt, 1 ), size( actt, 1 ) );
%     for ch1 = 1 : size( actt, 1 ) - 1
%         for ch2 = ch1 + 1 : size( actt, 1 )
%             conn( ch1, ch2 ) = corr( transpose( actt( ch1, : ) ), transpose( actt( ch2, : ) ) );
%             conn( ch2, ch1 ) = conn( ch1, ch2 );
%         end
%     end
%     conn_data12 = conn;
%     clear actt conn ch1 ch2
%
%     % -------------------------------------------------------------------------
%
%     save( [ 'Storage_fMRI_Sternberg_HSM_Conn_1', fname( 28 : end ) ], ...
%         'chs1', 'chs2', ...
%         'conn_data', 'conn_data1', 'conn_data2', 'conn_data12', ...
%         'conn_3', 'conn_31', 'conn_32', ...
%         '-v7.3' )
%
%     clear conn_data conn_data1 conn_data2 conn_data12 conn_3 conn_31 conn_32
%     clear acth_3 acth_31 acth_32
%     clear event nBins_event data data_1 data_2 chs1 chs2
%     clear fname fname0
%
%     disp( [ 'HSM_Conn 1: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
%
% end; clear fn
%
% clear flist flist0
%
