% Process_Hierarchy_of_Supported_Modules
% fMRI_Schizophrenia
clear; close all; clc



%% Make, Data for fMRI Schizophrenia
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
%     data = data_all{ 1, 3 };
%     edges = SD_getEdges( data, nBins );
%     data = SD_getStates( data, edges );
%     data = data ./ nBins;
%     data_3rd = data;
% 
%     data = [ data_1st, data_2nd, data_3rd ];
% 
%     event = [];
%     ct = 0;
%     for n = 1 : size( event_all, 2 )
%         tevent = event_all{ 1, n };
%         tevent( 1, : ) = tevent( 1, : ) + ct;
%         event = [ event, tevent ];
%         ct = ct + size( data_all{ 1, n }, 2 );
%     end; clear n ct tevent
% 
%     % -------------------------------------------------------------------------
% 
%     save( [ 'Storage_fMRI_Schizophrenia_Data', fname( 10 : end ) ], ...
%         'event', 'data', ...
%         '-v7.3' )
% 
%     clear event data
%     clear nBins edges data_1st data_2nd data_3rd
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

%% Generate, initial HSM for fMRI Schizophrenia
% 
% flist = dir( 'Storage_fMRI_Schizophrenia_Data*.mat' );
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
%     save( [ 'Storage_fMRI_Schizophrenia_HSM_Initial', fname( 32 : end ) ], ...
%         'vars_1', ...
%         '-v7.3' )
% 
%     clear vars_1
%     clear vars
%     clear event data
%     clear fname
% 
%     disp( [ 'HSM Initial: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
% 
% end; clear fn
% 
% clear flist
% 

%% Process, fMRI Schizophrenia for 1-data
% 
% flist = dir( 'Storage_fMRI_Schizophrenia_Data*.mat' );
% flist0 = dir( 'Storage_fMRI_Schizophrenia_HSM_Initial*.mat' );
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
% 
%     acth_3 = {};
% 
%     vars.learning = 'off';% 'on', 'off', or 'assign'.
%     [ vars, act ] = HSM_process_GPU( vars, [ data ] );
% 
%     acth = HSM_split( vars, act );
%     acth_3{ 1, 1 } = acth;
% 
%     % -------------------------------------------------------------------------
% 
%     for iter_out = 1 : 1
% 
%         vars.learning = 'on';% 'on', 'off', or 'assign'.
%         for iter_in = 1 : 5 * 48
%             [ vars, ~ ] = HSM_process_GPU( vars, [ data ] );
%         end
% 
%         vars.learning = 'off';% 'on', 'off', or 'assign'.
%         [ vars, act ] = HSM_process_GPU( vars, [ data ] );
% 
%         acth = HSM_split( vars, act );
%         acth_3{ 1 + iter_out, 1 } = acth;
% 
%     end
% 
%     save( [ 'Storage_fMRI_Schizophrenia_HSM_Process_1', fname( 32 : end ) ], ...
%         'acth_3', ...
%         '-v7.3' )
% 
%     clear acth_3
%     clear vars act acth iter_out iter_in
%     clear vars_1
%     clear event data
%     clear fname fname0
% 
%     disp( [ 'HSM_Process 1: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
% 
% end; clear fn
% 
% clear flist flist0
% 

%% Evaluate, fMRI Schizophrenia for 0-data
% 
% flist = dir( 'Storage_fMRI_Schizophrenia_Data*.mat' );
% flist0 = dir( 'Storage_fMRI_Schizophrenia_HSM_Process_1*.mat' );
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
%     event( 1 : 2, find( diff( event( 1, : ) ) == 1 ) + 1 ) = nan;
% 
%     learning_assign = zeros( 1, size( data, 2 ) );
%     for tr = 1 : size( event, 2 )
%         if ~isnan( event( 1, tr ) )
%             learning_assign( event( 1, tr ) + [ 0 : 1 ] ) = event( 2, tr );
%         end
%     end; clear tr
%     timeDomain = [ 0 : 1 ];
% 
%     % -------------------------------------------------------------------------
% 
%     t_learning_assign = learning_assign;
%     t_act = data;
%     t_act = t_act( :, learning_assign > 0 );
%     t_learning_assign = t_learning_assign( 1, learning_assign > 0 );
%     t_training = timeDomain >= 0 & timeDomain <= 1;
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
%     for beh = 1 : 3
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
%                         t_training = timeDomain >= 0 & timeDomain <= 1;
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
%     save( [ 'Storage_fMRI_Schizophrenia_HSM_Eval_0', fname( 32 : end ) ], ...
%         'acc_data', 'acce_data', 'm_data', ...
%         'acc_act_3', 'acce_act_3', 'm_act_3', ...
%         '-v7.3' )
% 
% 
%     clear learning_assign timeDomain
%     clear acc_data acce_data m_data acc_act_3 acce_act_3 m_act_3
%     clear acth_3
%     clear event data
%     clear fname fname0
% 
%     disp( [ 'HSM_Eval 0: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
% 
% end; clear fn
% 

%% Evaluate, fMRI Schizophrenia for 1-data
% 
% flist = dir( 'Storage_fMRI_Schizophrenia_Data*.mat' );
% flist0 = dir( 'Storage_fMRI_Schizophrenia_HSM_Process_1*.mat' );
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
%     half_width = 1;
% 
%     mdata = mean( data, 1 );
%     smdata = movmean( mdata, 2 * half_width + 1 );
%     [ pks_p, locs_p ] = findpeaks( smdata, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_n, locs_n ] = findpeaks( -smdata, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
% 
%     event = [ [ locs_p; 1 * ones( 1, length( locs_p ) ) ], [ locs_n; 2 * ones( 1, length( locs_n ) ) ] ];
%     [ ~, sort_idx ] = sort( event( 1, : ) );
%     event = event( :, sort_idx );
%     clear half_width mdata smdata pks_p pks_n locs_p locs_n sort_idx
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
%             acc_data( beh, iter ) = mean( acc, 1, 'omitnan' );
%         end
%     end
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
% 
%     % -------------------------------------------------------------------------
% 
%     act_pool = cell( 1, 2 );
%     for beh = 1 : 2
%         idxBehavior = event( 1, event( 2, : ) == beh );
%         idxBehavior = idxBehavior( idxBehavior >= 6 & idxBehavior <= size( data, 2 ) - 5 );
%         for n = 1 : length( idxBehavior )
%             act_pool{ 1, beh }( :, :, n ) = data( :, idxBehavior( n ) + [ -5 : 5 ] );
%         end
%         act_pool{ 2, beh } = median( act_pool{ 1, beh }, 3, 'omitnan' );
%         act_pool{ 1, beh } = mean( act_pool{ 1, beh }, 3, 'omitnan' );
%     end
%     m_data = act_pool;
%     clear act_pool beh idxBehavior n
% 
%     % -------------------------------------------------------------------------
% 
%     acths = acth_3;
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
%                             idxBehavior = idxBehavior( idxBehavior >= 6 & idxBehavior <= size( data, 2 ) - 5 );
%                             for n = 1 : length( idxBehavior )
%                                 act_pool{ 1, beh }( :, :, n ) = actt( :, idxBehavior( n ) + [ -5 : 5 ] );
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
%     acc_act_3 = acc_act;
%     m_act_3 = m_act;
%     clear acths acc_act m_act
%     clear acth m1 m2 h k actt
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%     clear act_pool beh idxBehavior n
% 
%     % -------------------------------------------------------------------------
% 
%     save( [ 'Storage_fMRI_Schizophrenia_HSM_Eval_1', fname( 32 : end ) ], ...
%         'event', ...
%         'acc_data', 'm_data', ...
%         'acc_act_3', 'm_act_3', ...
%         '-v7.3' )
% 
%     clear data event
%     clear acc_data m_data acc_act_3 m_act_3
%     clear acth_3
%     clear event data
%     clear fname fname0
% 
%     disp( [ 'HSM_Eval 1: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
% 
% end; clear fn
% 
% clear flist flist0
% 

%% Prepare, fMRI Schizophrenia for 2-data
% 
% flist = dir( 'Storage_fMRI_Schizophrenia_Data*.mat' );
% 
% pks_data = [];
% L_fn = [];
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     % -------------------------------------------------------------------------
% 
%     half_width = 1;
% 
%     mdata = mean( data, 1 );
%     smdata = movmean( mdata, 2 * half_width + 1 );
%     [ pks_p, locs_p ] = findpeaks( smdata, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_, locs_n ] = findpeaks( -smdata, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
% 
%     pks_data = [ pks_data, data( :, locs_p ) ];
%     L_fn( fn, 1 ) = length( locs_p );
%     clear half_width mdata smdata pks_p pks_n locs_p locs_n
% 
%     clear data
%     clear fname
% 
% end; clear fn
% 
% cum_L_fn = cumsum( L_fn );
% 
% k_C = 4;
% 
% data = pks_data;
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
% 
% save( [ 'Storage_fMRI_Schizophrenia_HSM_Prep_Center_2.mat' ], 'k_C', 'coact' )
% 

%% Evaluate, fMRI Schizophrenia for 2-data
% 
% load( 'Storage_fMRI_Schizophrenia_HSM_Prep_Center_2.mat' )
% 
% flist = dir( 'Storage_fMRI_Schizophrenia_Data*.mat' );
% flist0 = dir( 'Storage_fMRI_Schizophrenia_HSM_Process_1*.mat' );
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
%     half_width = 1;
% 
%     mdata = mean( data, 1 );
%     smdata = movmean( mdata, 2 * half_width + 1 );
%     [ pks_p, locs_p ] = findpeaks( smdata, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
%     [ pks_n, locs_n ] = findpeaks( -smdata, 'MinPeakDistance', half_width + 1, 'MinPeakWidth', 2 * half_width + 1 );
% 
%     event = [];
%     for k = 1 : k_C
%         event = [ event, [ locs_p( coact{ 2, 1 }{ fn, 1 } == k ); k * ones( 1, sum( ( coact{ 2, 1 }{ fn, 1 } == k ), 1 ) ) ] ];
%     end; clear k
%     event = [ event, [ locs_n; ( k_C + 1 ) * ones( 1, length( locs_n ) ) ] ];
%     [ ~, sort_idx ] = sort( event( 1, : ) );
%     event = event( :, sort_idx );
%     clear half_width mdata smdata pks_p pks_n locs_p locs_n sort_idx
% 
%     % -------------------------------------------------------------------------
% 
%     for beh = 1 : k_C + 1
%         for iter = 1 : 30
%             try
%                 idxBehavior = event( 1, event( 2, : ) == beh );
%                 idxRandom = randperm( size( data, 2 ), length( idxBehavior ) );
%                 idxBehavior = idxBehavior( randperm( length( idxBehavior ) ) );
%                 idxRandom = idxRandom( randperm( length( idxRandom ) ) );
%                 idxBehavior_Tr = idxBehavior( 1 : round( length( idxBehavior ) / 2 ) );
%                 idxBehavior_Te = idxBehavior( ( round( length( idxBehavior ) / 2 ) + 1 : end ) );
%                 idxRandom_Tr = idxRandom( 1 : round( length( idxRandom ) / 2 ) );
%                 idxRandom_Te = idxRandom( ( round( length( idxRandom ) / 2 ) + 1 : end ) );
% 
%                 idx_Tr = [ 1 * ones( length( idxBehavior_Tr ), 1 ); 2 * ones( length( idxRandom_Tr ), 1 ) ];
%                 idx_Te = [ 1 * ones( length( idxBehavior_Te ), 1 ); 2 * ones( length( idxRandom_Te ), 1 ) ];
%                 data_Tr = transpose( data( :, [ idxBehavior_Tr, idxRandom_Tr ] ) );
%                 data_Te = transpose( data( :, [ idxBehavior_Te, idxRandom_Te ] ) );
%                 Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                 idx_out = predict( Mdl, data_Te );
%                 acc = idx_out == idx_Te;
%                 acc_data( beh, iter ) = mean( acc, 1, 'omitnan' );
%             catch
%                 acc_data( beh, iter ) = nan;
%             end
%         end
%     end
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
% 
%     % -------------------------------------------------------------------------
% 
%     act_pool = cell( 1, k_C + 1 );
%     for beh = 1 : k_C + 1
%         idxBehavior = event( 1, event( 2, : ) == beh );
%         idxBehavior = idxBehavior( idxBehavior >= 6 & idxBehavior <= size( data, 2 ) - 5 );
%         for n = 1 : length( idxBehavior )
%             act_pool{ 1, beh }( :, :, n ) = data( :, idxBehavior( n ) + [ -5 : 5 ] );
%         end
%         act_pool{ 2, beh } = median( act_pool{ 1, beh }, 3, 'omitnan' );
%         act_pool{ 1, beh } = mean( act_pool{ 1, beh }, 3, 'omitnan' );
%         if isempty( idxBehavior )
%             act_pool{ 2, beh } = nan( 200, 11 );
%             act_pool{ 1, beh } = nan( 200, 11 );
%         end
%     end
%     m_data = act_pool;
%     clear act_pool beh idxBehavior n
% 
%     % -------------------------------------------------------------------------
% 
%     acths = acth_3;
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
%                                 try
%                                     idxBehavior = event( 1, event( 2, : ) == beh );
%                                     idxRandom = randperm( size( data, 2 ), length( idxBehavior ) );
%                                     idxBehavior = idxBehavior( randperm( length( idxBehavior ) ) );
%                                     idxRandom = idxRandom( randperm( length( idxRandom ) ) );
%                                     idxBehavior_Tr = idxBehavior( 1 : round( length( idxBehavior ) / 2 ) );
%                                     idxBehavior_Te = idxBehavior( ( round( length( idxBehavior ) / 2 ) + 1 : end ) );
%                                     idxRandom_Tr = idxRandom( 1 : round( length( idxRandom ) / 2 ) );
%                                     idxRandom_Te = idxRandom( ( round( length( idxRandom ) / 2 ) + 1 : end ) );
% 
%                                     idx_Tr = [ 1 * ones( length( idxBehavior_Tr ), 1 ); 2 * ones( length( idxRandom_Tr ), 1 ) ];
%                                     idx_Te = [ 1 * ones( length( idxBehavior_Te ), 1 ); 2 * ones( length( idxRandom_Te ), 1 ) ];
%                                     data_Tr = transpose( actt( :, [ idxBehavior_Tr, idxRandom_Tr ] ) );
%                                     data_Te = transpose( actt( :, [ idxBehavior_Te, idxRandom_Te ] ) );
%                                     Mdl = fitcecoc( data_Tr, idx_Tr );% SVM
%                                     idx_out = predict( Mdl, data_Te );
%                                     acc = idx_out == idx_Te;
%                                     acc_act{ m1, m2 }{ h, k }( beh, iter ) = mean( acc, 1, 'omitnan' );
%                                 catch
%                                     acc_act{ m1, m2 }{ h, k }( beh, iter ) = nan;
%                                 end
%                             end
%                         end
% 
%                         % -----------------------------------------------------
% 
%                         act_pool = cell( 1, k_C + 1 );
%                         for beh = 1 : k_C + 1
%                             idxBehavior = event( 1, event( 2, : ) == beh );
%                             idxBehavior = idxBehavior( idxBehavior >= 6 & idxBehavior <= size( data, 2 ) - 5 );
%                             for n = 1 : length( idxBehavior )
%                                 act_pool{ 1, beh }( :, :, n ) = actt( :, idxBehavior( n ) + [ -5 : 5 ] );
%                             end
%                             act_pool{ 2, beh } = median( act_pool{ 1, beh }, 3, 'omitnan' );
%                             act_pool{ 1, beh } = mean( act_pool{ 1, beh }, 3, 'omitnan' );
%                             if isempty( idxBehavior )
%                                 if h > 1
%                                     act_pool{ 2, beh } = nan( 256, 11 );
%                                     act_pool{ 1, beh } = nan( 256, 11 );
%                                 elseif h == 1
%                                     act_pool{ 2, beh } = nan( 200, 11 );
%                                     act_pool{ 1, beh } = nan( 200, 11 );
%                                 end
%                             end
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
%     m_act_3 = m_act;
%     clear acths acc_act m_act
%     clear acth m1 m2 h k actt
%     clear beh iter idxRandom idxBehavior idxBehavior_Tr idxBehavior_Te idxRandom_Tr idxRandom_Te idx_Tr idx_Te data_Tr data_Te Mdl idx_out acc
%     clear act_pool beh idxBehavior n
% 
%     % -------------------------------------------------------------------------
% 
%     save( [ 'Storage_fMRI_Schizophrenia_HSM_Eval_2', fname( 32 : end ) ], ...
%         'event', ...
%         'acc_data', 'm_data', ...
%         'acc_act_3', 'm_act_3', ...
%         '-v7.3' )
% 
%     clear data event
%     clear acc_data m_data acc_act_3 m_act_3
%     clear acth_3
%     clear event data
%     clear fname fname0
% 
%     disp( [ 'HSM_Eval 2: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
% 
% end; clear fn
% 
% clear flist flist0
% 
