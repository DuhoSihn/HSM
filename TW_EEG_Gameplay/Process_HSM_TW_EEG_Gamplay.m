% Process_Hierarchy_of_Supported_Modules
% TW_EEG_Gameplay
clear; close all; clc



%% Make, Data for EEG Gameplay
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
%     data_1 = data_T;
%     data_2 = data_A;
%     idx_realign = round( linspace( 1, size( data_1, 2 ), round( ( fsss / fss ) * size( data_1, 2 ) ) ) );
%     data_1 = double( data_1( :, idx_realign ) );
%     data_2 = double( data_2( :, idx_realign ) );
% 
%     [ ~, loc ] = min( abs( bsxfun( @minus, event( 1, : ), transpose( idx_realign ) ) ), [], 1 );
%     event( 1, : ) = loc;
%     clear idx_realign loc
% 
%     LPG_1 = getLPG( data_1, chanloc3D, 8 );
%     LPG_2 = getLPG( data_2, chanloc3D, 8 );
% 
%     nClusters = 2;
%     
%     centerClusters_1 = getCentersLPG( LPG_1, nClusters );
%     centerClusters_2 = getCentersLPG( LPG_2, nClusters );
% 
%     TW_1 = reshape( sum( permute( LPG_1, [ 1, 3, 4, 2 ] ) .* centerClusters_1, 2, 'omitnan' ), [ size( data_1, 1 ) * nClusters, size( data_1, 2 ) ] );
%     TW_2 = reshape( sum( permute( LPG_2, [ 1, 3, 4, 2 ] ) .* centerClusters_2, 2, 'omitnan' ), [ size( data_2, 1 ) * nClusters, size( data_2, 2 ) ] );
% 
%     data_1 = TW_1;
%     data_2 = TW_2;
% 
%     clear LPG_1 LPG_2 nClusters centerClusters_1 centerClusters_2 TW_1 TW_2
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
%     % -------------------------------------------------------------------------
% 
%     save( [ 'Storage_TW_EEG_Gameplay_Data', fname( 4 : end ) ], ...
%         'event', 'data_1', 'data_2', ...
%         '-v7.3' )
%     clear event data_1 data_2
%     clear fsss nBins data edges
%     clear fs fss data_D data_T data_A data_B
%     clear fname
% 
%     disp( [ 'Data: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
% 
% end; clear fn
% 
% clear flist
% 

%% Generate, initial HSM for EEG Gameplay
% 
% flist = dir( 'Storage_TW_EEG_Gameplay_Data*.mat' );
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
%     save( [ 'Storage_TW_EEG_Gameplay_HSM_Initial', fname( 29 : end ) ], ...
%         'vars_11', 'vars_12', ...
%         '-v7.3' )
%     clear vars_11 vars_12
%     clear vars
%     clear event data_1 data_2
%     clear fname
% 
%     disp( [ 'HSM Initial: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
% 
% end; clear fn
% 
% clear flist
% 

%% Process, EEG Gameplay for 1-data
%
% flist = dir( 'Storage_TW_EEG_Gameplay_Data*.mat' );
% flist0 = dir( 'Storage_TW_EEG_Gameplay_HSM_Initial*.mat' );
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
%         for iter_in = 1 : 5 * 1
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
%         for iter_in = 1 : 5 * 1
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
%     save( [ 'Storage_TW_EEG_Gameplay_HSM_Process_1', fname( 29 : end ) ], ...
%         'acth_31', ...
%         'acth_32', ...
%         '-v7.3' )
%
%     clear acth_31 acth_32
%     clear vars act acth iter_out iter_in
%     clear vars_11 vars_12 vars_211 vars_222 vars_212 vars_221
%     clear event data_1 data_2
%     clear fname fname0
%
%     disp( [ 'HSM_Process 1: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
%
% end; clear fn
%
% clear flist flist0
%

%% Evaluate, EEG Gameplay for 1-data
% 
% flist = dir( 'Storage_TW_EEG_Gameplay_Data*.mat' );
% flist0 = dir( 'Storage_TW_EEG_Gameplay_HSM_Process_1*.mat' );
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
%     data = data_1;
% 
%     % -------------------------------------------------------------------------
% 
%     for beh = 1 : 6
%         for iter = 1 : 30
%             if beh == 1
%                 idxBehavior = event( 1, event( 2, : ) == 90 );% SHOOT BUTTON
%             elseif beh == 2
%                 idxBehavior = event( 1, event( 2, : ) == 93 );% COLLECT STAR
%             elseif beh == 3
%                 idxBehavior = event( 1, event( 2, : ) == 94 );% COLLECT AMMO
%             elseif beh == 4
%                 idxBehavior = event( 1, event( 2, : ) == 91 );% PLAYER CRASH WALL
%             elseif beh == 5
%                 idxBehavior = event( 1, event( 2, : ) == 92 );% PLAYER CRASH ENEMY
%             elseif beh == 6
%                 idxBehavior = event( 1, event( 2, : ) == 97 );% MISSILE HIT ENEMY
%             end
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
%     act_pool = cell( 1, 6 );
%     for beh = 1 : 6
%         if beh == 1
%             idxBehavior = event( 1, event( 2, : ) == 90 );% SHOOT BUTTON
%         elseif beh == 2
%             idxBehavior = event( 1, event( 2, : ) == 93 );% COLLECT STAR
%         elseif beh == 3
%             idxBehavior = event( 1, event( 2, : ) == 94 );% COLLECT AMMO
%         elseif beh == 4
%             idxBehavior = event( 1, event( 2, : ) == 91 );% PLAYER CRASH WALL
%         elseif beh == 5
%             idxBehavior = event( 1, event( 2, : ) == 92 );% PLAYER CRASH ENEMY
%         elseif beh == 6
%             idxBehavior = event( 1, event( 2, : ) == 97 );% MISSILE HIT ENEMY
%         end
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
%                         for beh = 1 : 6
%                             for iter = 1 : 30
%                                 if beh == 1
%                                     idxBehavior = event( 1, event( 2, : ) == 90 );% SHOOT BUTTON
%                                 elseif beh == 2
%                                     idxBehavior = event( 1, event( 2, : ) == 93 );% COLLECT STAR
%                                 elseif beh == 3
%                                     idxBehavior = event( 1, event( 2, : ) == 94 );% COLLECT AMMO
%                                 elseif beh == 4
%                                     idxBehavior = event( 1, event( 2, : ) == 91 );% PLAYER CRASH WALL
%                                 elseif beh == 5
%                                     idxBehavior = event( 1, event( 2, : ) == 92 );% PLAYER CRASH ENEMY
%                                 elseif beh == 6
%                                     idxBehavior = event( 1, event( 2, : ) == 97 );% MISSILE HIT ENEMY
%                                 end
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
%                         act_pool = cell( 1, 6 );
%                         for beh = 1 : 6
%                             if beh == 1
%                                 idxBehavior = event( 1, event( 2, : ) == 90 );% SHOOT BUTTON
%                             elseif beh == 2
%                                 idxBehavior = event( 1, event( 2, : ) == 93 );% COLLECT STAR
%                             elseif beh == 3
%                                 idxBehavior = event( 1, event( 2, : ) == 94 );% COLLECT AMMO
%                             elseif beh == 4
%                                 idxBehavior = event( 1, event( 2, : ) == 91 );% PLAYER CRASH WALL
%                             elseif beh == 5
%                                 idxBehavior = event( 1, event( 2, : ) == 92 );% PLAYER CRASH ENEMY
%                             elseif beh == 6
%                                 idxBehavior = event( 1, event( 2, : ) == 97 );% MISSILE HIT ENEMY
%                             end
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
% 
%     % -------------------------------------------------------------------------
% 
%     for beh = 1 : 6
%         for iter = 1 : 30
%             if beh == 1
%                 idxBehavior = event( 1, event( 2, : ) == 90 );% SHOOT BUTTON
%             elseif beh == 2
%                 idxBehavior = event( 1, event( 2, : ) == 93 );% COLLECT STAR
%             elseif beh == 3
%                 idxBehavior = event( 1, event( 2, : ) == 94 );% COLLECT AMMO
%             elseif beh == 4
%                 idxBehavior = event( 1, event( 2, : ) == 91 );% PLAYER CRASH WALL
%             elseif beh == 5
%                 idxBehavior = event( 1, event( 2, : ) == 92 );% PLAYER CRASH ENEMY
%             elseif beh == 6
%                 idxBehavior = event( 1, event( 2, : ) == 97 );% MISSILE HIT ENEMY
%             end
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
%     act_pool = cell( 1, 6 );
%     for beh = 1 : 6
%         if beh == 1
%             idxBehavior = event( 1, event( 2, : ) == 90 );% SHOOT BUTTON
%         elseif beh == 2
%             idxBehavior = event( 1, event( 2, : ) == 93 );% COLLECT STAR
%         elseif beh == 3
%             idxBehavior = event( 1, event( 2, : ) == 94 );% COLLECT AMMO
%         elseif beh == 4
%             idxBehavior = event( 1, event( 2, : ) == 91 );% PLAYER CRASH WALL
%         elseif beh == 5
%             idxBehavior = event( 1, event( 2, : ) == 92 );% PLAYER CRASH ENEMY
%         elseif beh == 6
%             idxBehavior = event( 1, event( 2, : ) == 97 );% MISSILE HIT ENEMY
%         end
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
%                         for beh = 1 : 6
%                             for iter = 1 : 30
%                                 if beh == 1
%                                     idxBehavior = event( 1, event( 2, : ) == 90 );% SHOOT BUTTON
%                                 elseif beh == 2
%                                     idxBehavior = event( 1, event( 2, : ) == 93 );% COLLECT STAR
%                                 elseif beh == 3
%                                     idxBehavior = event( 1, event( 2, : ) == 94 );% COLLECT AMMO
%                                 elseif beh == 4
%                                     idxBehavior = event( 1, event( 2, : ) == 91 );% PLAYER CRASH WALL
%                                 elseif beh == 5
%                                     idxBehavior = event( 1, event( 2, : ) == 92 );% PLAYER CRASH ENEMY
%                                 elseif beh == 6
%                                     idxBehavior = event( 1, event( 2, : ) == 97 );% MISSILE HIT ENEMY
%                                 end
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
%                         act_pool = cell( 1, 6 );
%                         for beh = 1 : 6
%                             if beh == 1
%                                 idxBehavior = event( 1, event( 2, : ) == 90 );% SHOOT BUTTON
%                             elseif beh == 2
%                                 idxBehavior = event( 1, event( 2, : ) == 93 );% COLLECT STAR
%                             elseif beh == 3
%                                 idxBehavior = event( 1, event( 2, : ) == 94 );% COLLECT AMMO
%                             elseif beh == 4
%                                 idxBehavior = event( 1, event( 2, : ) == 91 );% PLAYER CRASH WALL
%                             elseif beh == 5
%                                 idxBehavior = event( 1, event( 2, : ) == 92 );% PLAYER CRASH ENEMY
%                             elseif beh == 6
%                                 idxBehavior = event( 1, event( 2, : ) == 97 );% MISSILE HIT ENEMY
%                             end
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
%     save( [ 'Storage_TW_EEG_Gameplay_HSM_Eval_1', fname( 29 : end ) ], ...
%         'acc_data1', 'm_data1', ...
%         'acc_data2', 'm_data2', ...
%         'acc_act_31', 'm_act_31', ...
%         'acc_act_32', 'm_act_32', ...
%         '-v7.3' )
% 
%     clear data
%     clear acc_data1 m_data1 acc_data2 m_data2 acc_act_31 m_act_31 acc_act_32 m_act_32
%     clear acth_31 acth_32
%     clear event data_1 data_2
%     clear fname fname0
% 
%     disp( [ 'HSM_Eval 1: ', num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
% 
% end; clear fn
% 
% clear flist flist0
% 
