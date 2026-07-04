% Analysis_Hierarchy_of_Supported_Modules
% EEG_Gameplay_woM
clear; close all; clc



%% Figure, Decoding (1)
%
% % load( 'Storage_EEG_Gameplay_Data.mat' )
% % load( 'Storage_EEG_Gameplay_HSM_Eval_1.mat' )
% %
% % % -------------------------------------------------------------------------
% %
% % acc_act = [];
% % for iter = 1 : 2
% %     for h = 1 : 4
% %        acc_act( 1 : 6, h, iter ) = mean( acc_act_31{ iter, 1 }{ h, 1 }, 2, 'omitnan' );
% %        % acc_act( 1 : 6, h, iter ) = mean( acc_act_32{ iter, 1 }{ h, 1 }, 2, 'omitnan' );
% %     end
% % end
% %
% % figure( 'Position', [ 100, 100, 900, 600 ] )
% % for iter = 1 : 2
% %     subplot( 1, 2, iter )
% %     bar( acc_act( :, :, iter ) )
% %     set( gca, 'ylim', [ 0, 1 ] )
% %     title( [ num2str( ( iter - 1 ) * 2 * size( data_T, 2 ) ) ] )
% % end
%
% 
% for m1 = [ 1 : 2 ]
%     for h = [ 1 : 4 ]
% 
%         flist = dir( 'Storage_EEG_Gameplay_HSM_Eval_1*.mat' );
% 
%         all_acc_data1 = [];
%         all_acc_data2 = [];
%         all_acc_act_31 = [];
%         all_acc_act_32 = [];
% 
%         for fn = 1 : size( flist, 1 )
% 
%             fname = flist( fn, 1 ).name;
% 
%             load( fname )
% 
%             all_acc_data1( :, fn ) = mean( acc_data1, 2, 'omitnan' );
%             all_acc_data2( :, fn ) = mean( acc_data2, 2, 'omitnan' );
%             all_acc_act_31( :, fn ) = mean( acc_act_31{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
%             all_acc_act_32( :, fn ) = mean( acc_act_32{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
% 
%         end; clear fn
% 
% 
%         xWidth = 0.1 * [ -1, 1 ];
%         markersize_pts = 5;
%         linewidth_line = 2;
%         color_pts = 0.5 * [ 1, 1, 1 ];
%         color_line1 = [ 1, 0, 0 ];
%         color_line2 = [ 0, 0, 1 ];
%         y_lim = [ 0.4, 0.9 ];
% 
%         figure( 'position', [ 100, 100, 400, 400 ] )
%         hold on
%         for tEvent = 1 : 6
%             pts = transpose( all_acc_data1( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.2;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_31( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.2;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear tEvent
%         set( gca, 'xlim', 0.5 + [ 0, 6 ], 'ylim', y_lim )
% 
%         figure( 'position', [ 100, 100, 400, 400 ] )
%         hold on
%         for tEvent = 1 : 6
%             pts = transpose( all_acc_data2( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.2;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_32( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.2;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear tEvent
%         set( gca, 'xlim', 0.5 + [ 0, 6 ], 'ylim', y_lim )
% 
%     end; clear h
% end; clear m1
% 

%% Figure, Dynamics (1)
% 
% flist = dir( 'Storage_EEG_Gameplay_HSM_Eval_1*.mat' );
% 
% ALL_proj_data1 = [];
% ALL_proj_data2 = [];
% ALL_proj_act_31 = [];
% ALL_proj_act_32 = [];
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     proj_data1 = {};
%     proj_data2 = {};
%     for mm = 1 : 2
%         mActs1 = [];
%         mActs2 = [];
%         for beh = 1 : 6
%             mActs1 = [ mActs1, m_data1{ mm, beh } ];
%             mActs2 = [ mActs2, m_data2{ mm, beh } ];
%         end
%         [ ~, score1, ~, ~, explained1, ~ ] = pca( transpose( mActs1 ) );
%         [ ~, score2, ~, ~, explained2, ~ ] = pca( transpose( mActs2 ) );
%         score1 = transpose( score1 );
%         score2 = transpose( score2 );
%         for beh = 1 : 6
%             proj_data1{ mm, beh } = score1( 1 : 3, ( beh - 1 ) * ( 21 ) + [ 1 : 21 ] );
%             proj_data2{ mm, beh } = score2( 1 : 3, ( beh - 1 ) * ( 21 ) + [ 1 : 21 ] );
%         end
%     end
%     clear mm beh mActs1 mActs2 score1 score2 explained1 explained2
% 
%     proj_act_31 = {};
%     proj_act_32 = {};
%     for m1 = 1 : 2
%         for h = 1 : 4
%             for mm = 1 : 2
%                 mActs_31 = [];
%                 mActs_32 = [];
%                 for beh = 1 : 6
%                     mActs_31 = [ mActs_31, m_act_31{ m1, 1 }{ h, 1 }{ mm, beh } ];
%                     mActs_32 = [ mActs_32, m_act_32{ m1, 1 }{ h, 1 }{ mm, beh } ];
%                 end
%                 [ ~, score_31, ~, ~, explained_31, ~ ] = pca( transpose( mActs_31 ) );
%                 [ ~, score_32, ~, ~, explained_32, ~ ] = pca( transpose( mActs_32 ) );
%                 score_31 = transpose( score_31 );
%                 score_32 = transpose( score_32 );
%                 for beh = 1 : 6
%                     proj_act_31{ m1, 1 }{ h, 1 }{ mm, beh } = score_31( 1 : 3, ( beh - 1 ) * ( 21 ) + [ 1 : 21 ] );
%                     proj_act_32{ m1, 1 }{ h, 1 }{ mm, beh } = score_32( 1 : 3, ( beh - 1 ) * ( 21 ) + [ 1 : 21 ] );
%                 end
%             end
%         end
%     end
%     clear m1 h mm beh mActs_31 mActs_32 score_31 score_32 explained_31 explained_32
% 
%     m1 = 2;
%     h = 1;
%     mm = 1;% 1: mean, 2: median
%     for beh = 1 : 6
%         ALL_proj_data1{ fn, beh } = proj_data1{ mm, beh };
%         ALL_proj_data2{ fn, beh } = proj_data2{ mm, beh };
%         ALL_proj_act_31{ fn, beh } = proj_act_31{ m1, 1 }{ h, 1 }{ mm, beh };
%         ALL_proj_act_32{ fn, beh } = proj_act_32{ m1, 1 }{ h, 1 }{ mm, beh };
%     end
%     clear m1 h mm beh
% 
%     clear acc_data1 m_data1 acc_data2 m_data2 acc_act_31 m_act_31 acc_act_32 m_act_32
%     clear fname
% 
% end; clear fn
% 
% clear flist
% 
% % -------------------------------------------------------------------------
% 
% colors = turbo( 6 + 2 );
% colors = colors( 2 : end - 1, : );
% line_width = 2;
% 
% % -------------------------------------------------------------------------
% 
% fn = 2;
% ALL_proj_act = ALL_proj_act_31;
% % ALL_proj_act = ALL_proj_act_32;
% proj_act = { ALL_proj_act{ fn, 1 }, ALL_proj_act{ fn, 2 }, ALL_proj_act{ fn, 3 }, ALL_proj_act{ fn, 4 }, ALL_proj_act{ fn, 5 }, ALL_proj_act{ fn, 6 } };
% 
% % -------------------------------------------------------------------------
% 
% figure( 'Position', [ 100, 100, 300, 300 ] )
% hold on
% for beh = 1 : 6
%     plot3( proj_act{ 1, beh }( 1, : ), proj_act{ 1, beh }( 2, : ), proj_act{ 1, beh }( 3, : ), 'Color', colors( beh, : ), 'LineWidth', line_width )
% end; clear beh
% 

%% Figure, Similarity (1)
% 
% flist = dir( 'Storage_EEG_Gameplay_HSM_Eval_1*.mat' );
% 
% CS_m_data1 = {};
% CS_m_data2 = {};
% CS_m_act_31 = {};
% CS_m_act_32 = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     m1 = 2;
%     h = 4;
%     mm = 1;% 1: mean, 2: median
% 
%     mAct_data1 = m_data1;
%     mAct_data2 = m_data2;
%     mAct_31 = m_act_31{ m1, 1 }{ h, 1 };
%     mAct_32 = m_act_32{ m1, 1 }{ h, 1 };
% 
%     Ls = size( mAct_data1, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
% 
%             a1 = mAct_data1{ mm, s1 };
%             a2 = mAct_data1{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data1{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             a1 = mAct_data2{ mm, s1 };
%             a2 = mAct_data2{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data2{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             a1 = mAct_31{ mm, s1 };
%             a2 = mAct_31{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_act_31{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             a1 = mAct_32{ mm, s1 };
%             a2 = mAct_32{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_act_32{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%         end
%     end
%     clear Ls s1 s2 a1 a2
% 
%     clear mAct_data1 mAct_data2 mAct_31 mAct_32
% 
%     clear acc_data1 m_data1 acc_data2 m_data2 acc_act_31 m_act_31 acc_act_32 m_act_32
%     clear fname
% 
% end; clear fn
% 
% clear flist
% 
% % -------------------------------------------------------------------------
% 
% c_lim = [ 0.97, 1 ];
% % c_lim = [ 0.99, 1 ];
% 
% 
% % CS_m = CS_m_data1;
% % CS_m = CS_m_data2;
% CS_m = CS_m_act_31;
% % CS_m = CS_m_act_32;
% 
% Ls = size( CS_m, 1 );
% for s1 = 1 : Ls
%     for s2 = 1 : Ls
%         CS_m{ s1, s2 } = mean( CS_m{ s1, s2 }, 3, 'omitnan' );
%     end
% end
% 
% figure( 'position', [ 0, 0, 1000, 1000 ] )
% for s1 = 1 : Ls
%     for s2 = 1 : Ls
%         subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%         imagesc( CS_m{ s1, s2 }, c_lim )
%         colormap( gca, turbo )
%         axis image
%         set( gca, 'xtick', [], 'ytick', [] )
%     end
% end
% 
% % -------------------------------------------------------------------------
% 
% c_lim = 4 * 10 ^ (-3) * [ -1, 1 ];
% 
% 
% % CS_m = CS_m_data1;
% % CS_m = CS_m_data2;
% CS_m = CS_m_act_31;
% % CS_m = CS_m_act_32;
% 
% Ls = size( CS_m, 1 );
% for s1 = 1 : Ls
%     for s2 = 1 : Ls
%         CS_m{ s1, s2 } = mean( CS_m{ s1, s2 }, 3, 'omitnan' );
%     end
% end
% Lt = size( CS_m{ 1, 1 }, 1 );
% 
% CSs = cell2mat( CS_m );
% 
% [ embedding, scaled_eigval ] = diffusion_mapping( CSs, 3, 0.5, 0 );
% 
% CSe = [];% [ time X condition ]
% for s1 = 1 : Ls
%     CSe = [ CSe, embedding( ( s1 - 1 ) * Lt + [ 1 : Lt ], 1 ) ];
% end
% if h == 3 || h == 2, CSe = -CSe; end
% 
% figure
% imagesc( CSe, c_lim )
% colormap( gca, turbo )
% colorbar
% ylabel( 'Time' )
% xlabel( 'Condition' )
% 

%% Figure, Modularity (1)
% 
% load( 'Storage_EEG_Gameplay_Data.mat' )
% load( 'Storage_EEG_Gameplay_HSM_Eval_1.mat' )
% 
% % -------------------------------------------------------------------------
% 
% mm = 1;% 1: mean, 2: median
% 
% c_lim = [ 0, 0.04 ];
% 
% % h = 4;
% k = 1;
% r = 1;
% iter = 2;
% 
% figure( 'position', [ 100, 100, 800, 200 ] )
% for h = 1 : 4
%     % mAct = m_data1;
%     % mAct = m_data2;
%     mAct = m_act_31{ iter, r }{ h, k };
%     % mAct = m_act_32{ iter, r }{ h, k };
%     Ls = size( mAct, 2 );
%     KLDs = [];
%     for s = 1 : Ls
%         a1 = mAct{ mm, s };
%         a2 = ones( size( a1 ) );
%         a1 = a1 ./ sum( a1, 1, 'omitnan' );
%         a2 = a2 ./ sum( a2, 1, 'omitnan' );
%         KLD = sum( a1 .* log2( a1 ./ a2 ), 1, 'omitnan' );
%         KLDs( s, : ) = KLD;
%     end
%     subplot( 1, 4, h )
%     imagesc( KLDs, c_lim )
%     colormap( gca, turbo )
%     axis image
%     ylabel( 'Input' )
%     xlabel( 'Time' )
% end
% 

%% Figure, Similarity of Selective units (1)
% 
% load( 'Storage_EEG_Gameplay_Data.mat' )
% load( 'Storage_EEG_Gameplay_HSM_Eval_1.mat' )
% 
% % -------------------------------------------------------------------------
% 
% mm = 1;% 1: mean, 2: median
% 
% thr = 1 / 8;
% 
% c_lim = [ 0, 1 ];
% 
% h = 4;
% k = 1;
% r = 1;
% iter = 2;
% 
% figure( 'position', [ 0, 0, 1000, 1000 ] )
% % mAct = m_data1;
% % mAct = m_data2;
% mAct = m_act_31{ iter, r }{ h, k };
% % mAct = m_act_32{ iter, r }{ h, k };
% Ls = size( mAct, 2 );
% for s1 = 1 : Ls
%     for s2 = 1 : Ls
%         a1 = mAct{ mm, s1 };
%         a2 = mAct{ mm, s2 };
%         sa1 = sort( a1, 1, 'descend' );
%         sa2 = sort( a2, 1, 'descend' );
%         sa1 = sa1( round( size( sa1, 1 ) * thr ), : );
%         sa2 = sa2( round( size( sa2, 1 ) * thr ), : );
%         a1( a1 < sa1 ) = 0;
%         a2( a2 < sa2 ) = 0;
%         a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%         a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%         CS = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
%         subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%         imagesc( CS, c_lim )
%         colormap( gca, turbo )
%         axis image
%         set( gca, 'xtick', [], 'ytick', [] )
%     end
% end
% 

%% Figure, Reproduction (1)
% 
% load( 'chanloc.mat' )
% 
% elecloc = chanloc2D;
% boundary = [ 0, 0, 1.2 ];
% resol = 300;
% NN = 5;
% marker_size = 3;
% colors = turbo;
% 
% xWidth = 0.2 * [ -1, 1 ];
% % markersize_pts = 1;
% % linewidth_line = 2;
% color_pts = 0.5 * [ 1, 1, 1 ];
% % color_line = [ 0, 0, 0 ];
% font_size = 20;
% y_lim = 20 * [ -1, 1 ];
% 
% % -------------------------------------------------------------------------
% 
% load( 'Storage_EEG_Gameplay_HSM_Repr_Center_1.mat' )
% 
% % coact = coact_1;
% % coact = coact_2;
% coact = coact_31;
% % coact = coact_32;
% 
% % clim = [ 0, 1 ];
% clim = [ 0, 2 ];
% 
% % -------------------------------------------------------------------------
% 
% figure( 'position', [ 100, 100, 1000, 200 ] )
% for k = 1 : k_C
%     subplot( 1, k_C, k )
%     data = transpose( coact{ 1, 1 }( k, : ) );
%     marker_idx = true( 63, 1 );
%     EEG_topo_magnitude( data, elecloc, boundary, resol, NN, marker_idx, marker_size, clim, colors );
% end
% 
% % -------------------------------------------------------------------------
% 
% flist = dir( 'Storage_EEG_Gameplay_HSM_Repr_1*.mat' );
% 
% dB_cluster = [];
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     % dB_cluster( :, :, fn ) = dB_cluster_1;
%     % dB_cluster( :, :, fn ) = dB_cluster_2;
%     dB_cluster( :, :, fn ) = dB_cluster_31;
%     % dB_cluster( :, :, fn ) = dB_cluster_32;
% 
%     clear dB_cluster_1 dB_cluster_2 dB_cluster_31 dB_cluster_32
%     clear fname
% 
% end; clear fn
% dB_cluster( isinf( dB_cluster ) ) = nan;
% 
% pVals_Cluster = [];
% for k = 1 : k_C
%     for tEvent = 1 : 6
%         pVals_Cluster( tEvent, k ) = signrank( squeeze( dB_cluster( tEvent, k, : ) ), 0, 'tail', 'both' );
%     end
% end
% pVals_Cluster = reshape( mafdr( pVals_Cluster( : ), 'BHFDR', 'true' ), [ 6, k_C ] );
% 
% for k = 1 : k_C
%     figure( 'position', [ 100, 100, 120, 200 ] )
%     hold on
%     bar( median( dB_cluster( :, k, : ), 3, 'omitnan' ), 'w' )
%     for tEvent = 1 : 6
%         pts = squeeze( dB_cluster( tEvent, k, : ) );
%         xRange = tEvent + xWidth;
%         plot( xWidth( 2 ) * ( 2 * rand( length( pts ), 1 ) - 1 ) + tEvent, pts, '.', 'color', color_pts )
%         % fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         if pVals_Cluster( tEvent, k ) < 0.05
%             text( tEvent, 0.8 * y_lim( 2 ), '*', 'FontSize', font_size, 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle' )
%         end
%     end; clear tEvent
%     set( gca, 'xlim', [ 0.5, 6.5 ], 'ylim', y_lim, 'xtick', [ 1 : 6 ], 'xticklabel', { '1', '2', '3', '4', '5', '6' } )
% end; clear k
% 

%% Figure, Reproduction [Correlation between centers] (1)
% 
% load( 'Storage_EEG_Gameplay_HSM_Repr_Center_1.mat' )
% 
% % -------------------------------------------------------------------------
% 
% m_coact = [];
% 
% coact = coact_1{ 1, 1 };
% % coact = coact_2{ 1, 1 };
% % coact = coact_31{ 1, 1 };
% % coact = coact_32{ 1, 1 };
% ct_k = 0;
% for k1 = 1 : k_C - 1
%     for k2 = k1 + 1 : k_C
%         ct_k = ct_k + 1;
%         m_coact( ct_k, 1 ) = corr( transpose( coact( k1, : ) ), transpose( coact( k2, : ) ) );
%     end
% end
% 
% % coact = coact_1{ 1, 1 };
% coact = coact_2{ 1, 1 };
% % coact = coact_31{ 1, 1 };
% % coact = coact_32{ 1, 1 };
% ct_k = 0;
% for k1 = 1 : k_C - 1
%     for k2 = k1 + 1 : k_C
%         ct_k = ct_k + 1;
%         m_coact( ct_k, 2 ) = corr( transpose( coact( k1, : ) ), transpose( coact( k2, : ) ) );
%     end
% end
% 
% % coact = coact_1{ 1, 1 };
% % coact = coact_2{ 1, 1 };
% coact = coact_31{ 1, 1 };
% % coact = coact_32{ 1, 1 };
% ct_k = 0;
% for k1 = 1 : k_C - 1
%     for k2 = k1 + 1 : k_C
%         ct_k = ct_k + 1;
%         m_coact( ct_k, 3 ) = corr( transpose( coact( k1, : ) ), transpose( coact( k2, : ) ) );
%     end
% end
% 
% % coact = coact_1{ 1, 1 };
% % coact = coact_2{ 1, 1 };
% % coact = coact_31{ 1, 1 };
% coact = coact_32{ 1, 1 };
% ct_k = 0;
% for k1 = 1 : k_C - 1
%     for k2 = k1 + 1 : k_C
%         ct_k = ct_k + 1;
%         m_coact( ct_k, 4 ) = corr( transpose( coact( k1, : ) ), transpose( coact( k2, : ) ) );
%     end
% end
% 
% clear coact k1 k2 ct_k
% 
% % -------------------------------------------------------------------------
% 
% xWidth = 0.2 * [ -1, 1 ];
% markersize_pts = 1;
% linewidth_line = 2;
% color_pts = 0.5 * [ 1, 1, 1 ];
% color_line = [ 0, 0, 0 ];
% y_lim = 1 * [ -1, 1 ];
% 
% figure( 'position', [ 100, 100, 120, 200 ] )
% hold on
% pts = m_coact( :, 1 );
% % pts = m_coact( :, 2 );
% xRange = 1 + xWidth;
% fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
% pts = m_coact( :, 3 );
% % pts = m_coact( :, 4 );
% xRange = 2 + xWidth;
% fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
% set( gca, 'xlim', [ 0.5, 2.5 ], 'ylim', y_lim, 'xtick', [ 1 : 2 ], 'xticklabel', { 'Original', 'HSM' } )
% ylabel( 'Pearson correlation' )
% 
% pVals = [];
% pVals( 1, 1 ) = ranksum( m_coact( :, 1 ), m_coact( :, 3 ), 'tail', 'both' );
% pVals( 1, 2 ) = ranksum( m_coact( :, 1 ), m_coact( :, 3 ), 'tail', 'left' );
% pVals( 2, 1 ) = ranksum( m_coact( :, 2 ), m_coact( :, 4 ), 'tail', 'both' );
% pVals( 2, 2 ) = ranksum( m_coact( :, 2 ), m_coact( :, 4 ), 'tail', 'left' );
% 
