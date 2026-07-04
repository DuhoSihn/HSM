% Analysis_Hierarchy_of_Supported_Modules
% fMRI_Sternberg_woM
clear; close all; clc



%% Count, Events...
% 
% % 1:= "NP": "Novel Positive (Probe was a member of this trial's List); correct response is button 1.",
% % 2:= "NN": "Novel Negative (Probe not a member of any List); correct response is button 2. Low cognitive control demands.",
% % 3:= "RN": "Recent Negative (Probe a member of previous trial's List); correct response is button 2. High cognitive control demands."
% % 4:= Error trial
% 
% flist = dir( 'Storage_fMRI_Sternberg_Data*.mat' );
% 
% nEvents = [];
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for tEvent = 1 : 4
%         nEvents( fn, tEvent ) = length( find( event( 2, : ) == tEvent ) ); 
%     end; clear tEvent
% 
% end; clear fn
% 
% figure
% plot( sum( nEvents, 2 ), '-o' )
% 
% figure
% errorbar( [ 1 : 4 ], mean( nEvents, 1 ), std( nEvents, 0, 1 ) )
% set( gca, 'xlim', 0.5 + [ 0, 4 ] )
% 

%% Figure, Decoding (1)
% 
% % load( 'Storage_fMRI_Sternberg_Data.mat' )
% % load( 'Storage_fMRI_Sternberg_HSM_Eval_1.mat' )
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
%         flist = dir( 'Storage_fMRI_Sternberg_HSM_Eval_1*.mat' );
% 
%         all_acc_data = [];
%         all_acc_act = [];
%         for fn = 1 : size( flist, 1 )
% 
%             fname = flist( fn, 1 ).name;
% 
%             load( fname )
% 
%             all_acc_data( :, fn ) = acc_data;
%             all_acc_act( :, fn ) = acc_act_3{ m1, 1 }{ h, 1 };
% 
%         end; clear fn
% 
%         timeDomain = 1.2 * [ 0 : 8 ];
% 
%         figure( 'position', [ 100, 100, 400, 400 ] )
%         hold on
%         % errorbar( timeDomain, mean( all_acc_data, 2, 'omitnan' ), std( all_acc_data, 0, 2, 'omitnan' ), '-r' )
%         % errorbar( timeDomain, mean( all_acc_act, 2, 'omitnan' ), std( all_acc_act, 0, 2, 'omitnan' ), '-b' )
%         errorbar( timeDomain, mean( all_acc_data, 2, 'omitnan' ), std( all_acc_data, 0, 2, 'omitnan' ) / sqrt( size( all_acc_data, 2 ) ), '-r' )
%         errorbar( timeDomain, mean( all_acc_act, 2, 'omitnan' ), std( all_acc_act, 0, 2, 'omitnan' ) / sqrt( size( all_acc_act, 2 ) ), '-b' )
% 
%     end; clear h
% end; clear m1
% 
% 
% for m1 = [ 1 : 2 ]
%     for h = [ 1 : 4 ]
% 
%         flist = dir( 'Storage_fMRI_Sternberg_HSM_Eval_1*.mat' );
% 
%         all_acc_data = [];
%         all_acc_act = [];
% 
%         for fn = 1 : size( flist, 1 )
% 
%             fname = flist( fn, 1 ).name;
% 
%             load( fname )
% 
%             all_acc_data( :, fn ) = mean( acce_data, 2, 'omitnan' );
%             all_acc_act( :, fn ) = mean( acce_act_3{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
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
%         y_lim = [ 0.4, 1 ];
% 
%         figure( 'position', [ 100, 100, 400, 400 ] )
%         hold on
%         for tEvent = 1 : 4
%             pts = transpose( all_acc_data( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.2;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.2;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear tEvent
%         set( gca, 'xlim', 0.5 + [ 0, 4 ], 'ylim', y_lim )
% 
%     end; clear h
% end; clear m1
% 

%% Figure, Dynamics (1)
%
% flist = dir( 'Storage_fMRI_Sternberg_HSM_Eval_1*.mat' );
%
% ALL_proj_data = [];
% ALL_proj_data1 = [];
% ALL_proj_data2 = [];
% ALL_proj_act_3 = [];
% ALL_proj_act_31 = [];
% ALL_proj_act_32 = [];
%
% half_width = 8;
%
% for fn = 1 : size( flist, 1 )
%
%     fname = flist( fn, 1 ).name;
%
%     load( fname )
%
%     proj_data = {};
%     proj_data1 = {};
%     proj_data2 = {};
%     for mm = 1 : 2
%         mActs = [];
%         mActs1 = [];
%         mActs2 = [];
%         for n = 1 : 2
%             mActs = [ mActs, m_data{ mm, n } ];
%             mActs1 = [ mActs1, m_data1{ mm, n } ];
%             mActs2 = [ mActs2, m_data2{ mm, n } ];
%         end
%         [ ~, score, ~, ~, explained, ~ ] = pca( transpose( mActs ) );
%         [ ~, score1, ~, ~, explained1, ~ ] = pca( transpose( mActs1 ) );
%         [ ~, score2, ~, ~, explained2, ~ ] = pca( transpose( mActs2 ) );
%         score = transpose( score );
%         score1 = transpose( score1 );
%         score2 = transpose( score2 );
%         for n = 1 : 2
%             proj_data{ mm, n } = score( 1 : 3, ( n - 1 ) * ( 2 * half_width + 1 ) + [ 1 : 2 * half_width + 1 ] );
%             proj_data1{ mm, n } = score1( 1 : 3, ( n - 1 ) * ( 2 * half_width + 1 ) + [ 1 : 2 * half_width + 1 ] );
%             proj_data2{ mm, n } = score2( 1 : 3, ( n - 1 ) * ( 2 * half_width + 1 ) + [ 1 : 2 * half_width + 1 ] );
%         end
%     end
%     clear mm n mActs mActs1 mActs2 score score1 score2 explained explained1 explained2
%
%     proj_act_3 = {};
%     proj_act_31 = {};
%     proj_act_32 = {};
%     for m1 = 1 : 2
%         for h = 1 : 4
%             for mm = 1 : 2
%                 mActs_3 = [];
%                 mActs_31 = [];
%                 mActs_32 = [];
%                 for n = 1 : 2
%                     mActs_3 = [ mActs_3, m_act_3{ m1, 1 }{ h, 1 }{ mm, n } ];
%                     mActs_31 = [ mActs_31, m_act_31{ m1, 1 }{ h, 1 }{ mm, n } ];
%                     mActs_32 = [ mActs_32, m_act_32{ m1, 1 }{ h, 1 }{ mm, n } ];
%                 end
%                 [ ~, score_3, ~, ~, explained_3, ~ ] = pca( transpose( mActs_3 ) );
%                 [ ~, score_31, ~, ~, explained_31, ~ ] = pca( transpose( mActs_31 ) );
%                 [ ~, score_32, ~, ~, explained_32, ~ ] = pca( transpose( mActs_32 ) );
%                 score_3 = transpose( score_3 );
%                 score_31 = transpose( score_31 );
%                 score_32 = transpose( score_32 );
%                 for n = 1 : 2
%                     proj_act_3{ m1, 1 }{ h, 1 }{ mm, n } = score_3( 1 : 3, ( n - 1 ) * ( 2 * half_width + 1 ) + [ 1 : 2 * half_width + 1 ] );
%                     proj_act_31{ m1, 1 }{ h, 1 }{ mm, n } = score_31( 1 : 3, ( n - 1 ) * ( 2 * half_width + 1 ) + [ 1 : 2 * half_width + 1 ] );
%                     proj_act_32{ m1, 1 }{ h, 1 }{ mm, n } = score_32( 1 : 3, ( n - 1 ) * ( 2 * half_width + 1 ) + [ 1 : 2 * half_width + 1 ] );
%                 end
%             end
%         end
%     end
%     clear m1 h mm n mActs_3 mActs_31 mActs_32 score_3 score_31 score_32 explained_3 explained_31 explained_32
%
%     m1 = 2;
%     h = 1;
%     mm = 1;% 1: mean, 2: median
%     for n = 1 : 2
%         ALL_proj_data{ fn, n } = proj_data{ mm, n };
%         ALL_proj_data1{ fn, n } = proj_data1{ mm, n };
%         ALL_proj_data2{ fn, n } = proj_data2{ mm, n };
%         ALL_proj_act_3{ fn, n } = proj_act_3{ m1, 1 }{ h, 1 }{ mm, n };
%         ALL_proj_act_31{ fn, n } = proj_act_31{ m1, 1 }{ h, 1 }{ mm, n };
%         ALL_proj_act_32{ fn, n } = proj_act_32{ m1, 1 }{ h, 1 }{ mm, n };
%     end
%     clear m1 h mm n
%
%     clear acc_data n_data m_data acc_data1 n_data1 m_data1 acc_data2 n_data2 m_data2 acc_act_3 n_act_3 m_act_3 acc_act_31 n_act_31 m_act_31 acc_act_32 n_act_32 m_act_32
%     clear fname
%
% end; clear fn
%
% clear flist
%
% % -------------------------------------------------------------------------
%
% colors = turbo( 2 + 2 );
% colors = colors( 2 : end - 1, : );
% line_width = 2;
%
% % -------------------------------------------------------------------------
%
% fn = 2;
% proj_act_3 = { ALL_proj_act_3{ fn, 1 }, ALL_proj_act_3{ fn, 2 } };
%
% % -------------------------------------------------------------------------
%
% figure( 'Position', [ 100, 100, 300, 300 ] )
% hold on
% for beh = 1 : 2
%     plot3( proj_act_3{ 1, beh }( 1, : ), proj_act_3{ 1, beh }( 2, : ), proj_act_3{ 1, beh }( 3, : ), 'Color', colors( beh, : ), 'LineWidth', line_width )
% end; clear beh
%

%% Figure, Similarity (1)
% 
% flist = dir( 'Storage_fMRI_Sternberg_HSM_Eval_1*.mat' );
% 
% CS_m_data = {};
% CS_m_data1 = {};
% CS_m_data2 = {};
% CS_m_act_3 = {};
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
%     mAct_data = m_data;
%     mAct_data1 = m_data1;
%     mAct_data2 = m_data2;
%     mAct_3 = m_act_3{ m1, 1 }{ h, 1 };
%     mAct_31 = m_act_31{ m1, 1 }{ h, 1 };
%     mAct_32 = m_act_32{ m1, 1 }{ h, 1 };
% 
%     Ls = size( mAct_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
% 
%             a1 = mAct_data{ mm, s1 };
%             a2 = mAct_data{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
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
%             a1 = mAct_3{ mm, s1 };
%             a2 = mAct_3{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_act_3{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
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
%     clear mAct_data mAct_data1 mAct_data2 mAct_3 mAct_31 mAct_32
% 
%     clear acc_data n_data m_data acc_data1 n_data1 m_data1 acc_data2 n_data2 m_data2 acc_act_3 n_act_3 m_act_3 acc_act_31 n_act_31 m_act_31 acc_act_32 n_act_32 m_act_32
%     clear fname
% 
% end; clear fn
% 
% clear flist
% 
% % -------------------------------------------------------------------------
% 
% c_lim = [ 0.85, 1 ];
% % c_lim = [ 0.90, 1 ];
% 
% 
% % CS_m = CS_m_data;
% % CS_m = CS_m_data1;
% % CS_m = CS_m_data2;
% CS_m = CS_m_act_3;
% % CS_m = CS_m_act_31;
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
% c_lim = 0.02 * [ -1, 1 ];
% 
% 
% % CS_m = CS_m_data;
% % CS_m = CS_m_data1;
% % CS_m = CS_m_data2;
% CS_m = CS_m_act_3;
% % CS_m = CS_m_act_31;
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
% if h == 2 || h == 1, CSe = -CSe; end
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
% load( 'Storage_fMRI_Sternberg_Data.mat' )
% load( 'Storage_fMRI_Sternberg_HSM_Eval_1.mat' )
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
% load( 'Storage_fMRI_Sternberg_Data.mat' )
% load( 'Storage_fMRI_Sternberg_HSM_Eval_1.mat' )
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
% load( 'Storage_fMRI_Sternberg_HSM_Repr_Center_1.mat' )
% 
% % % coact = coact_0;
% % % coact = coact_1;
% % % coact = coact_2;
% % coact = coact_3;
% % % coact = coact_31;
% % % coact = coact_32;
% %
% % % clim = [ 0, 1 ];
% % clim = [ 0, 2 ];
% %
% % % -------------------------------------------------------------------------
% %
% % figure( 'position', [ 100, 100, 1000, 200 ] )
% % for k = 1 : k_C
% %     subplot( 1, k_C, k )
% %     data = transpose( coact{ 1, 1 }( k, : ) );
% %     marker_idx = true( 63, 1 );
% %     EEG_topo_magnitude( data, elecloc, boundary, resol, NN, marker_idx, marker_size, clim, colors );
% % end
% %
% % % -------------------------------------------------------------------------
% 
% flist = dir( 'Storage_fMRI_Sternberg_HSM_Repr_1*.mat' );
% 
% dB_cluster = [];
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     % dB_cluster( :, :, fn ) = dB_cluster_0;
%     % dB_cluster( :, :, fn ) = dB_cluster_1;
%     % dB_cluster( :, :, fn ) = dB_cluster_2;
%     dB_cluster( :, :, fn ) = dB_cluster_3;
%     % dB_cluster( :, :, fn ) = dB_cluster_31;
%     % dB_cluster( :, :, fn ) = dB_cluster_32;
% 
%     clear dB_cluster_0 dB_cluster_1 dB_cluster_2 dB_cluster_3 dB_cluster_31 dB_cluster_32
%     clear fname
% 
% end; clear fn
% dB_cluster( isinf( dB_cluster ) ) = nan;
% 
% pVals_Cluster = [];
% for k = 1 : k_C
%     for tEvent = 1 : 4%10
%         pVals_Cluster( tEvent, k ) = signrank( squeeze( dB_cluster( tEvent, k, : ) ), 0, 'tail', 'both' );
%     end
% end
% % pVals_Cluster = reshape( mafdr( pVals_Cluster( : ), 'BHFDR', 'true' ), [ 10, k_C ] );
% pVals_Cluster = reshape( mafdr( pVals_Cluster( : ), 'BHFDR', 'true' ), [ 4, k_C ] );
% 
% rho_clusters = [];
% pVal_clusters = [];
% for k = 1 : k_C
%     vals1 = squeeze( dB_cluster( :, k, : ) );
%     vals2 = repmat( transpose( [ 1 : size( dB_cluster, 1 ) ] ), [ 1, size( dB_cluster, 3 ) ] );
%     [ rho_clusters( k, 1 ), pVal_clusters( k, 1 ) ] = corr( vals1( : ), vals2( : ), 'rows', 'complete', 'Type', 'Spearman' );
%     clear vals1 vals2
% end; clear k
% disp( [ 'rho = ', num2str( transpose( rho_clusters ) ) ] )
% disp( [ 'p = ', num2str( transpose( pVal_clusters ) ) ] )
% 
% for k = 1 : k_C
%     figure( 'position', [ 100, 100, 120, 200 ] )
%     hold on
%     bar( median( dB_cluster( :, k, : ), 3, 'omitnan' ), 'w' )
%     for tEvent = 1 : 4%10
%         pts = squeeze( dB_cluster( tEvent, k, : ) );
%         xRange = tEvent + xWidth;
%         plot( xWidth( 2 ) * ( 2 * rand( length( pts ), 1 ) - 1 ) + tEvent, pts, '.', 'color', color_pts )
%         % fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         if pVals_Cluster( tEvent, k ) < 0.05
%             text( tEvent, 0.8 * y_lim( 2 ), '*', 'FontSize', font_size, 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle' )
%         end
%     end; clear tEvent
%     % set( gca, 'xlim', [ 0.5, 10.5 ], 'ylim', y_lim, 'xtick', [ 1 : 10 ], 'xticklabel', { '1', '2', '3', '4', '5', '6', '7', '8', '9', '10' } )
%     set( gca, 'xlim', [ 0.5, 4.5 ], 'ylim', y_lim, 'xtick', [ 1 : 4 ], 'xticklabel', { '1', '2', '3', '4' } )
% end; clear k
% 

%% Figure, Connectivity, fMRI Sternberg for 1-data
%
% flist = dir( 'Storage_fMRI_Sternberg_HSM_Conn_1*.mat' );
%
% ALL_conn_data = [];
% ALL_conn_data1 = [];
% ALL_conn_data2 = [];
% ALL_conn_data12 = [];
% ALL_conn_3 = [];
% ALL_conn_31 = [];
% ALL_conn_32 = [];
%
% for fn = 1 : size( flist, 1 )
%
%     fname = flist( fn, 1 ).name;
%
%     load( fname )
%
%     ALL_conn_data( :, :, fn ) = conn_data;
%     ALL_conn_data1( :, :, fn ) = conn_data1;
%     ALL_conn_data2( :, :, fn ) = conn_data2;
%     ALL_conn_data12( :, :, fn ) = conn_data12;
%     ALL_conn_3( :, :, fn ) = conn_3{ 2, 1 }{ 1, 1 };
%     ALL_conn_31( :, :, fn ) = conn_31{ 2, 1 }{ 1, 1 };
%     ALL_conn_32( :, :, fn ) = conn_32{ 2, 1 }{ 1, 1 };
%
%     clear conn_data conn_data1 conn_data2 conn_data12 conn_3 conn_31 conn_32
%     clear fname
%
% end; clear fn
%
% clear flist
%
% % -------------------------------------------------------------------------
%
% atlas_networks = importdata( 'schaefer200x7CommunityAffiliation.1D' );
% [ sort_atlas_networks, idx_sort ] = sort( atlas_networks );
% B_ALL = transpose( find( diff( sort_atlas_networks ) == 1 ) ) + 0.5;
% B_2N1 = cumsum( [ sum( atlas_networks == 1, 1 ) ] ) + 0.5;
% B_2N2 = cumsum( [ sum( atlas_networks == 6, 1 ) ] ) + 0.5;
% B_4N = cumsum( [ sum( atlas_networks == 1, 1 ), sum( atlas_networks == 2, 1 ), sum( atlas_networks == 6, 1 ) ] ) + 0.5;
%
% conn_data = mean( ALL_conn_data, 3, 'omitnan' );
% conn_data1 = mean( ALL_conn_data1, 3, 'omitnan' );
% conn_data2 = mean( ALL_conn_data2, 3, 'omitnan' );
% conn_data12 = mean( ALL_conn_data12, 3, 'omitnan' );
% conn_3 = mean( ALL_conn_3, 3, 'omitnan' );
% conn_31 = mean( ALL_conn_31, 3, 'omitnan' );
% conn_32 = mean( ALL_conn_32, 3, 'omitnan' );
%
% % conn_data = atanh( conn_data );
%
% c_lim = 0.5 * [ -1, 1 ];
%
% conn = conn_data;
% conn = conn( idx_sort, idx_sort );
% figure
% imagesc( conn, c_lim )
% colormap( gca, turbo )
% axis image
% hold on
% for r = 1 : 6
%     plot( 0.5 + [ 0, 200 ], B_ALL( r ) * [ 1, 1 ], '--k' )
%     plot( B_ALL( r ) * [ 1, 1 ], 0.5 + [ 0, 200 ], '--k' )
% end; clear r
% set( gca, 'xtick', [], 'ytick', [] )
%
% conn = conn_3;
% conn = conn( idx_sort, idx_sort );
% figure
% imagesc( conn, c_lim )
% colormap( gca, turbo )
% axis image
% hold on
% for r = 1 : 6
%     plot( 0.5 + [ 0, 200 ], B_ALL( r ) * [ 1, 1 ], '--k' )
%     plot( B_ALL( r ) * [ 1, 1 ], 0.5 + [ 0, 200 ], '--k' )
% end; clear r
% set( gca, 'xtick', [], 'ytick', [] )
%
% conn = conn_data1;
% figure
% imagesc( conn, c_lim )
% colormap( gca, turbo )
% axis image
% hold on
% for r = 1 : 1
%     plot( 0.5 + [ 0, length( chs1 ) ], B_2N1( r ) * [ 1, 1 ], '--k' )
%     plot( B_2N1( r ) * [ 1, 1 ], 0.5 + [ 0, length( chs1 ) ], '--k' )
% end; clear r
% set( gca, 'xtick', [], 'ytick', [] )
%
% conn = conn_31;
% figure
% imagesc( conn, c_lim )
% colormap( gca, turbo )
% axis image
% hold on
% for r = 1 : 1
%     plot( 0.5 + [ 0, length( chs1 ) ], B_2N1( r ) * [ 1, 1 ], '--k' )
%     plot( B_2N1( r ) * [ 1, 1 ], 0.5 + [ 0, length( chs1 ) ], '--k' )
% end; clear r
% set( gca, 'xtick', [], 'ytick', [] )
%
% conn = conn_data2;
% figure
% imagesc( conn, c_lim )
% colormap( gca, turbo )
% axis image
% hold on
% for r = 1 : 1
%     plot( 0.5 + [ 0, length( chs2 ) ], B_2N2( r ) * [ 1, 1 ], '--k' )
%     plot( B_2N2( r ) * [ 1, 1 ], 0.5 + [ 0, length( chs2 ) ], '--k' )
% end; clear r
% set( gca, 'xtick', [], 'ytick', [] )
%
% conn = conn_32;
% figure
% imagesc( conn, c_lim )
% colormap( gca, turbo )
% axis image
% hold on
% for r = 1 : 1
%     plot( 0.5 + [ 0, length( chs2 ) ], B_2N2( r ) * [ 1, 1 ], '--k' )
%     plot( B_2N2( r ) * [ 1, 1 ], 0.5 + [ 0, length( chs2 ) ], '--k' )
% end; clear r
% set( gca, 'xtick', [], 'ytick', [] )
%
% % -------------------------------------------------------------------------
%
% L1_conn = conn_data( idx_sort, idx_sort );
% L2_conn = conn_3( idx_sort, idx_sort );
% L1_conn( logical( triu( ones( size( L1_conn, 1 ), size( L1_conn, 2 ) ) ) ) ) = nan;
% L2_conn( logical( triu( ones( size( L2_conn, 1 ), size( L2_conn, 2 ) ) ) ) ) = nan;
% L1_conn = L1_conn( : );
% L2_conn = L2_conn( : );
% L1_conn = L1_conn( ~isnan( L1_conn ) );
% L2_conn = L2_conn( ~isnan( L2_conn ) );
%
% [ rho_L, pVal_L ] = corr( L1_conn, L2_conn, 'type', 'Spearman', 'tail', 'both' );
% disp( [ '200 parcels, rho = ', num2str( rho_L ), ', p = ', num2str( pVal_L ) ] )
%
% disp( [ 'Median 1 = ', num2str( median( L1_conn, 1, 'omitnan' ) ), ' +- ', num2str( mad( L1_conn, 1, 1 ) ) ] )
% disp( [ 'Median 2 = ', num2str( median( L2_conn, 1, 'omitnan' ) ), ' +- ', num2str( mad( L2_conn, 1, 1 ) ) ] )
%
% pVal_LM = ranksum( L1_conn, L2_conn, 'tail', 'both' );
% disp( [ '200 parcels, median, p = ', num2str( pVal_LM ) ] )
%
% hist_edges = [ -1 : 0.05 : 1 ];
% hist_mean = ( hist_edges( 1 : end - 1 ) + hist_edges( 2 : end ) ) / 2;
% L1_hist = histcounts( L1_conn, hist_edges );
% L2_hist = histcounts( L2_conn, hist_edges );
%
% figure
% hold on
% plot( hist_mean, L1_hist, '-b' )
% plot( hist_mean, L2_hist, '-r' )
%
% % -------------------------------------------------------------------------
%
% L1_conn = conn_data1;
% L2_conn = conn_31;
% L1_conn( logical( triu( ones( size( L1_conn, 1 ), size( L1_conn, 2 ) ) ) ) ) = nan;
% L2_conn( logical( triu( ones( size( L2_conn, 1 ), size( L2_conn, 2 ) ) ) ) ) = nan;
% L1_conn = L1_conn( : );
% L2_conn = L2_conn( : );
% L1_conn = L1_conn( ~isnan( L1_conn ) );
% L2_conn = L2_conn( ~isnan( L2_conn ) );
%
% [ rho_L, pVal_L ] = corr( L1_conn, L2_conn, 'type', 'Spearman', 'tail', 'both' );
% disp( [ '64 parcels, rho = ', num2str( rho_L ), ', p = ', num2str( pVal_L ) ] )
%
% disp( [ 'Median 1 = ', num2str( median( L1_conn, 1, 'omitnan' ) ), ' +- ', num2str( mad( L1_conn, 1, 1 ) ) ] )
% disp( [ 'Median 2 = ', num2str( median( L2_conn, 1, 'omitnan' ) ), ' +- ', num2str( mad( L2_conn, 1, 1 ) ) ] )
%
% pVal_LM = ranksum( L1_conn, L2_conn, 'tail', 'both' );
% disp( [ '64 parcels, median, p = ', num2str( pVal_LM ) ] )
%
% hist_edges = [ -1 : 0.05 : 1 ];
% hist_mean = ( hist_edges( 1 : end - 1 ) + hist_edges( 2 : end ) ) / 2;
% L1_hist = histcounts( L1_conn, hist_edges );
% L2_hist = histcounts( L2_conn, hist_edges );
%
% figure
% hold on
% plot( hist_mean, L1_hist, '-b' )
% plot( hist_mean, L2_hist, '-r' )
%
% % -------------------------------------------------------------------------
%
% L1_conn = conn_data2;
% L2_conn = conn_32;
% L1_conn( logical( triu( ones( size( L1_conn, 1 ), size( L1_conn, 2 ) ) ) ) ) = nan;
% L2_conn( logical( triu( ones( size( L2_conn, 1 ), size( L2_conn, 2 ) ) ) ) ) = nan;
% L1_conn = L1_conn( : );
% L2_conn = L2_conn( : );
% L1_conn = L1_conn( ~isnan( L1_conn ) );
% L2_conn = L2_conn( ~isnan( L2_conn ) );
%
% [ rho_L, pVal_L ] = corr( L1_conn, L2_conn, 'type', 'Spearman', 'tail', 'both' );
% disp( [ '76 parcels, rho = ', num2str( rho_L ), ', p = ', num2str( pVal_L ) ] )
%
% disp( [ 'Median 1 = ', num2str( median( L1_conn, 1, 'omitnan' ) ), ' +- ', num2str( mad( L1_conn, 1, 1 ) ) ] )
% disp( [ 'Median 2 = ', num2str( median( L2_conn, 1, 'omitnan' ) ), ' +- ', num2str( mad( L2_conn, 1, 1 ) ) ] )
%
% pVal_LM = ranksum( L1_conn, L2_conn, 'tail', 'both' );
% disp( [ '76 parcels, median, p = ', num2str( pVal_LM ) ] )
%
% hist_edges = [ -1 : 0.05 : 1 ];
% hist_mean = ( hist_edges( 1 : end - 1 ) + hist_edges( 2 : end ) ) / 2;
% L1_hist = histcounts( L1_conn, hist_edges );
% L2_hist = histcounts( L2_conn, hist_edges );
%
% figure
% hold on
% plot( hist_mean, L1_hist, '-b' )
% plot( hist_mean, L2_hist, '-r' )
%

%% Figure, Reproduction [Correlation between centers] (1)
%
% load( 'Storage_fMRI_Sternberg_HSM_Repr_Center_1.mat' )
%
% % -------------------------------------------------------------------------
%
% m_coact = [];
%
% coact = coact_0{ 1, 1 };
% % coact = coact_1{ 1, 1 };
% % coact = coact_2{ 1, 1 };
% % coact = coact_3{ 1, 1 };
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
% % coact = coact_0{ 1, 1 };
% coact = coact_1{ 1, 1 };
% % coact = coact_2{ 1, 1 };
% % coact = coact_3{ 1, 1 };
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
% % coact = coact_0{ 1, 1 };
% % coact = coact_1{ 1, 1 };
% coact = coact_2{ 1, 1 };
% % coact = coact_3{ 1, 1 };
% % coact = coact_31{ 1, 1 };
% % coact = coact_32{ 1, 1 };
% ct_k = 0;
% for k1 = 1 : k_C - 1
%     for k2 = k1 + 1 : k_C
%         ct_k = ct_k + 1;
%         m_coact( ct_k, 3 ) = corr( transpose( coact( k1, : ) ), transpose( coact( k2, : ) ) );
%     end
% end
%
% % coact = coact_0{ 1, 1 };
% % coact = coact_1{ 1, 1 };
% % coact = coact_2{ 1, 1 };
% coact = coact_3{ 1, 1 };
% % coact = coact_31{ 1, 1 };
% % coact = coact_32{ 1, 1 };
% ct_k = 0;
% for k1 = 1 : k_C - 1
%     for k2 = k1 + 1 : k_C
%         ct_k = ct_k + 1;
%         m_coact( ct_k, 4 ) = corr( transpose( coact( k1, : ) ), transpose( coact( k2, : ) ) );
%     end
% end
%
% % coact = coact_0{ 1, 1 };
% % coact = coact_1{ 1, 1 };
% % coact = coact_2{ 1, 1 };
% % coact = coact_3{ 1, 1 };
% coact = coact_31{ 1, 1 };
% % coact = coact_32{ 1, 1 };
% ct_k = 0;
% for k1 = 1 : k_C - 1
%     for k2 = k1 + 1 : k_C
%         ct_k = ct_k + 1;
%         m_coact( ct_k, 5 ) = corr( transpose( coact( k1, : ) ), transpose( coact( k2, : ) ) );
%     end
% end
%
% % coact = coact_0{ 1, 1 };
% % coact = coact_1{ 1, 1 };
% % coact = coact_2{ 1, 1 };
% % coact = coact_3{ 1, 1 };
% % coact = coact_31{ 1, 1 };
% coact = coact_32{ 1, 1 };
% ct_k = 0;
% for k1 = 1 : k_C - 1
%     for k2 = k1 + 1 : k_C
%         ct_k = ct_k + 1;
%         m_coact( ct_k, 6 ) = corr( transpose( coact( k1, : ) ), transpose( coact( k2, : ) ) );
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
% % pts = m_coact( :, 3 );
% xRange = 1 + xWidth;
% fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
% pts = m_coact( :, 4 );
% % pts = m_coact( :, 5 );
% % pts = m_coact( :, 6 );
% xRange = 2 + xWidth;
% fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
% set( gca, 'xlim', [ 0.5, 2.5 ], 'ylim', y_lim, 'xtick', [ 1 : 2 ], 'xticklabel', { 'Original', 'HSM' } )
% ylabel( 'Pearson correlation' )
%
% pVals = [];
% pVals( 1, 1 ) = ranksum( m_coact( :, 1 ), m_coact( :, 4 ), 'tail', 'both' );
% pVals( 1, 2 ) = ranksum( m_coact( :, 1 ), m_coact( :, 4 ), 'tail', 'left' );
%
