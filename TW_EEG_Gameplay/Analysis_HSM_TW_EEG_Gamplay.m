% Analysis_Hierarchy_of_Supported_Modules
% TW_EEG_Gameplay
clear; close all; clc



%% Figure, Decoding (1)
%
% % load( 'Storage_TW_EEG_Gameplay_Data.mat' )
% % load( 'Storage_TW_EEG_Gameplay_HSM_Eval_1.mat' )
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
%         flist = dir( 'Storage_TW_EEG_Gameplay_HSM_Eval_1*.mat' );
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
% flist = dir( 'Storage_TW_EEG_Gameplay_HSM_Eval_1*.mat' );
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
% flist = dir( 'Storage_TW_EEG_Gameplay_HSM_Eval_1*.mat' );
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
