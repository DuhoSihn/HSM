% Analysis_Hierarchy_of_Supported_Modules
clear; close all; clc



%% Figure 1
% % 
% % hh = 3;
% % mm = 8;
% % 
% % rns = {};
% % for h = 1 : hh
% %     rn = rand( 1, mm );
% %     rn = rn - mean( rn( : ), 1 );
% %     rn = rn / mean( abs( rn( : ) ), 1 );
% %     rn = ( h^2  / 3 ) * rn;
% %     rn = exp( rn );
% %     rn = rn / mean( rn( : ), 1 );
% %     cn = rn;
% %     clear rn
% %     for m = 1 : mm
% %         rn = rand( 8, 4 );
% %         rn = rn - mean( rn( : ), 1 );
% %         rn = rn / mean( abs( rn( : ) ), 1 );
% %         rn = cn( 1, m ) * rn;
% %         rn = exp( rn );
% %         rn = rn / mean( rn( : ), 1 );
% %         rns{ h, m } = rn;
% %         clear rn
% %     end; clear m
% %     clear cn
% % end; clear h
% % 
% % rrns = rns;
% % rrns{ 2, 1 } = rns{ 2, 8 };
% % rrns{ 2, 8 } = rns{ 2, 1 };
% % rrns{ 2, 2 } = rns{ 2, 4 };
% % rrns{ 2, 4 } = rns{ 2, 2 };
% % rrns{ 3, 1 } = rns{ 3, 4 };
% % rrns{ 3, 4 } = rns{ 3, 1 };
% % 
% % rns = rrns;
% % 
% % save( 'Results_Figure_1.mat', 'hh', 'mm', 'rns' )
% 
% 
% load( 'Results_Figure_1.mat' )
% 
% c_lim = [ 0, 12 ];
% 
% figure( 'position', [ 100, 100, 300, 200 ] )
% for h = 1 : hh
%     for m = 1 : mm
%         subplot( hh, mm, ( h - 1 ) * mm + m )
%         imagesc( rns{ h, m }, c_lim )
%         axis image
%         axis off
%     end; clear m
% end; clear h
% 
% % figure; imagesc( nan, [ 0, 1 ] ); colorbar
% 
% figure( 'position', [ 100, 100, 1600, 160 ] )
% hold on
% for m1 = 1 : mm
%     for m2 = 1 : mm
%         plot( [ m1, m2 ], [ 1, 2 ], '-', 'color', 0.5 * [ 1, 1, 1 ], 'linewidth', 1 )
%     end; clear m2
% end; clear m1
% set( gca, 'xlim', 0.5 + [ 0, mm ], 'ylim', [ 1, 2 ], 'xtick', [], 'ytick', [] )
% axis off
% 
% figure( 'position', [ 100, 100, 300, 100 ] )
% imagesc( rand( 8, 64 ), [ 0, 1 ] )
% colormap( gray )
% axis off
% 
% c_lim_sm = [ 0, 8 ];
% figure( 'position', [ 100, 100, 200, 200 ] )
% rn = rand( 16, 32 );
% rn = rn - mean( rn( : ), 1 );
% rn = rn / mean( abs( rn( : ) ), 1 );
% rn = 3 * rn;
% rn = exp( rn );
% rn = rn / mean( rn( : ), 1 );
% imagesc( rn, c_lim_sm )
% axis image
% axis off
% 
% c_lim_sm = [ 0, 8 ];
% figure( 'position', [ 100, 100, 200, 200 ] )
% rn = rand( 16, 1 );
% rn = rn - mean( rn( : ), 1 );
% rn = rn / mean( abs( rn( : ) ), 1 );
% rn = 2 * rn;
% rn = exp( rn );
% rn = rn / mean( rn( : ), 1 );
% imagesc( rn, c_lim_sm )
% axis image
% axis off
% 
% rnL = 16;
% rn = rand( 1, rnL );
% rn = rn - mean( rn( : ), 1 );
% rn = rn / mean( abs( rn( : ) ), 1 );
% rn = 0.5 * rn;
% rn = exp( rn );
% rn = rn / mean( rn( : ), 1 );
% rn1 = rn;
% rn = rn - mean( rn( : ), 1 );
% rn = rn / mean( abs( rn( : ) ), 1 );
% rn = 1 * rn;
% rn = exp( rn );
% rn = rn / mean( rn( : ), 1 );
% rn2 = rn;
% 
% figure( 'position', [ 100, 100, 200, 200 ] )
% hold on
% plot( rn1, '-', 'linewidth', 2, 'color', 0.7 * [ 1, 1, 0 ] )
% plot( rn2, '-', 'linewidth', 2, 'color', 0.3 * [ 1, 1, 0 ] )
% set( gca, 'xlim', 0.5 + [ 0, rnL ], 'xtick', [], 'ytick', [] )
% 

%% Figure 2
% 
% varsT = struct;
% varsT.nBins = 8;
% varsT.std = 0.5;
% varsT.rep = 1;
% varsT.iter = 40;
% varsT.order = 'regular';% 'regular' or 'random'
% varsT = TD_gen( varsT );
% 
% c_lim = [ 0, 0.3 ];
% 
% img = reshape( varsT.data( :, 1 ), [ 8, 8 ] );
% figure( 'position', [ 100, 100, 300, 300 ] )
% imagesc( img, c_lim )
% colormap( gca, gray )
% set( gca, 'xtick', [], 'ytick', [] )
% axis image
% 
% img = reshape( varsT.data( :, 6 ), [ 8, 8 ] );
% figure( 'position', [ 100, 100, 300, 300 ] )
% imagesc( img, c_lim )
% colormap( gca, gray )
% set( gca, 'xtick', [], 'ytick', [] )
% axis image
% 
% colors = turbo( 16 );
% line_width = 2;
% 
% figure( 'position', [ 100, 100, 300, 300 ] )
% hold on
% for n1 = 1 : 8
%     plot( [ n1, n1 ] - 0.2, [ 1, 8 ], 'linewidth', line_width, 'color', colors( n1, : ) )
%     plot( [ n1, n1 ] + 0.2, [ 1, 8 ], 'linewidth', line_width, 'color', colors( n1, : ) )
% end; clear n1
% for n2 = 1 : 8
%     plot( [ 1, 8 ], [ n2, n2 ] - 0.2, 'linewidth', line_width, 'color', colors( n2 + 8, : ) )
%     plot( [ 1, 8 ], [ n2, n2 ] + 0.2, 'linewidth', line_width, 'color', colors( n2 + 8, : ) )
% end; clear n2
% set( gca, 'xlim', 0.5 + [ 0, 8 ], 'ylim', 0.5 + [ 0, 8 ], 'xtick', [], 'ytick', [] )
% axis off
% 

%% Analysis, Toy_Dynamics
% 
% dname = 'Toy_Dynamics';
% 
% fname = [ 'Summary_Data_', dname, '.mat' ];
% 
% load( fname )
% 
% % -------------------------------------------------------------------------
% 
% h = 4;
% 
% colors = parula( 6 );
% line_width = 2;
% 
% figure( 'Position', [ 100, 100, 300, 300 ] )
% hold on
% plot( acc_data, '--', 'Color', 'k', 'LineWidth', line_width )
% for iter = 1 : 6
%     % plot( acc_act_regular_0{ iter, 1 }{ h, 1 }, '-', 'Color', colors( iter, : ), 'LineWidth', line_width )
%     % plot( acc_act_regular_1{ iter, 1 }{ h, 1 }, '-', 'Color', colors( iter, : ), 'LineWidth', line_width )
%     % plot( acc_act_regular_2{ iter, 1 }{ h, 1 }, '-', 'Color', colors( iter, : ), 'LineWidth', line_width )
%     plot( acc_act_regular_3{ iter, 1 }{ h, 1 }, '-', 'Color', colors( iter, : ), 'LineWidth', line_width )
% end; clear iter
% plot( [ 0, length( acc_data ) + 1 ], ( 1 / size( CS_data, 1 ) ) * [ 1, 1 ], ':k', 'LineWidth', 1 )
% set( gca, 'xlim', 0.5 + [ 0, length( acc_data ) ] )
% legend( ...
%     'Data', ...
%     [ 'Before learning' ], ...
%     [ 'After ', num2str( 1 * 2 * 10240 ), ' samples learning' ], ...
%     [ 'After ', num2str( 2 * 2 * 10240 ), ' samples learning' ], ...
%     [ 'After ', num2str( 3 * 2 * 10240 ), ' samples learning' ], ...
%     [ 'After ', num2str( 4 * 2 * 10240 ), ' samples learning' ], ...
%     [ 'After ', num2str( 5 * 2 * 10240 ), ' samples learning' ] )
% 
% % -------------------------------------------------------------------------
% 
% c_lim = [ 0.7, 1 ];
% 
% iter = 6;
% h = 4;
% 
% figure( 'position', [ 0, 0, 1000, 1000 ] )
% Ls = size( CS_data, 2 );
% for s1 = 1 : Ls
%     for s2 = 1 : Ls
%         subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%         % imagesc( CS_data{ s1, s2 }, c_lim )
%         imagesc( CS_act_regular{ s1, s2 }( :, :, h, iter ), c_lim )
%         % imagesc( CS_act_random{ s1, s2 }( :, :, h, iter ), c_lim )
%         colormap( gca, turbo )
%         axis image
%         set( gca, 'xtick', [], 'ytick', [] )
%     end; clear s2
% end; clear s1
% 
% % -------------------------------------------------------------------------
% 
% c_lim = [ 0.7, 1 ];
% 
% iter = 6;
% h = 4;
% 
% figure( 'position', [ 0, 0, 1000, 1000 ] )
% Ls = size( CS_data, 2 );
% for s1 = 1 : Ls
%     for s2 = 1 : Ls
%         subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%         % imagesc( CS_data{ s1, s2 }, c_lim )
%         imagesc( CS_act_regular_0{ s1, s2 }( :, :, h, iter ), c_lim )
%         % imagesc( CS_act_random_0{ s1, s2 }( :, :, h, iter ), c_lim )
%         colormap( gca, turbo )
%         axis image
%         set( gca, 'xtick', [], 'ytick', [] )
%     end; clear s2
% end; clear s1
% 
% % -------------------------------------------------------------------------
% 
% figure( 'position', [ 100, 100, 300, 150 ] )
% imagesc( nan, [ -1, 1 ] ); colormap( gca, turbo ); colorbar
% 
% % -------------------------------------------------------------------------
% 
% c_lim = [ 0.7, 1 ];
% 
% for iter = [ 1, 6 ]
%     for h = [ 1 : 4 ]
% 
%         figure( 'position', [ 0, 0, 1000, 1000 ] )
%         Ls = size( CS_data, 2 );
%         for s1 = 1 : Ls
%             for s2 = 1 : Ls
%                 subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%                 % imagesc( CS_data{ s1, s2 }, c_lim )
%                 imagesc( CS_act_regular{ s1, s2 }( :, :, h, iter ), c_lim )
%                 % imagesc( CS_act_random{ s1, s2 }( :, :, h, iter ), c_lim )
%                 colormap( gca, turbo )
%                 axis image
%                 set( gca, 'xtick', [], 'ytick', [] )
%             end; clear s2
%         end; clear s1
% 
%     end; clear h
% end; clear iter
% 
% for iter = [ 1, 6 ]
%     for h = [ 1 : 4 ]
% 
%         figure( 'position', [ 0, 0, 1000, 1000 ] )
%         Ls = size( CS_data, 2 );
%         for s1 = 1 : Ls
%             for s2 = 1 : Ls
%                 subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%                 % imagesc( CS_data{ s1, s2 }, c_lim )
%                 % imagesc( CS_act_regular{ s1, s2 }( :, :, h, iter ), c_lim )
%                 imagesc( CS_act_random{ s1, s2 }( :, :, h, iter ), c_lim )
%                 colormap( gca, turbo )
%                 axis image
%                 set( gca, 'xtick', [], 'ytick', [] )
%             end; clear s2
%         end; clear s1
% 
%     end; clear h
% end; clear iter
% 
% figure( 'position', [ 0, 0, 1000, 1000 ] )
% Ls = size( CS_data, 2 );
% for s1 = 1 : Ls
%     for s2 = 1 : Ls
%         subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%         imagesc( CS_data{ s1, s2 }, c_lim )
%         % imagesc( CS_act_regular{ s1, s2 }( :, :, h, iter ), c_lim )
%         % imagesc( CS_act_random{ s1, s2 }( :, :, h, iter ), c_lim )
%         colormap( gca, turbo )
%         axis image
%         set( gca, 'xtick', [], 'ytick', [] )
%     end; clear s2
% end; clear s1
% 

%% Analysis, EEG_Gameplay
% 
% dname = 'EEG_Gameplay';
% 
% fname = [ 'Summary_Data_', dname, '.mat' ];
% 
% load( fname )
% 
% % -------------------------------------------------------------------------
% 
% all_acc_data = all_acc_data( [ 1, 6, 2, 3, 5, 4 ], : );
% all_acc_act = all_acc_act( [ 1, 6, 2, 3, 5, 4 ], :, :, : );
% 
% t_all_CS_data = {};
% t_all_CS_act = {};
% ct_s1 = 0;
% for s1 = [ 1, 6, 2, 3, 5, 4 ]
%     ct_s1 = ct_s1 + 1;
%     ct_s2 = 0;
%     for s2 = [ 1, 6, 2, 3, 5, 4 ]
%         ct_s2 = ct_s2 + 1;
%         t_all_CS_data{ ct_s1, ct_s2 } = all_CS_data{ s1, s2 };
%         t_all_CS_act{ ct_s1, ct_s2 } = all_CS_act{ s1, s2 };
%     end; clear s2 ct_s2
% end; clear s1 ct_s1
% all_CS_data = t_all_CS_data;
% all_CS_act = t_all_CS_act;
% clear t_all_CS_data t_all_CS_act
% 
% % -------------------------------------------------------------------------
% 
% xWidth = 0.03 * [ -1, 1 ];
% markersize_pts = 5;
% linewidth_line = 1;
% color_pts = 0.5 * [ 1, 1, 1 ];
% color_line0 = [ 0, 0, 0 ];
% color_lines = cool( 4 );
% y_lim = [ 0.4, 0.9 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 6
%         pts = transpose( all_acc_data( beh, : ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, :, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 7 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 6 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 6 ], 'xticklabel', { 'Shooting 1', 'Shooting 2', 'Collecting 1', 'Collecting 2', 'Crashing', 'Error' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
% end; clear iter
% 
% % -------------------------------------------------------------------------
% 
% h = 4;
% 
% c_lim = [ 0.975, 1 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, :, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
% end; clear iter
% 

%% Analysis, EEG_Gameplay_woM
% 
% dname = 'EEG_Gameplay_woM';
% 
% fname = [ 'Summary_Data_', dname, '.mat' ];
% 
% load( fname )
% 
% % -------------------------------------------------------------------------
% 
% all_acc_data = all_acc_data( [ 1, 6, 2, 3, 5, 4 ], : );
% all_acc_act = all_acc_act( [ 1, 6, 2, 3, 5, 4 ], :, :, : );
% 
% t_all_CS_data = {};
% t_all_CS_act = {};
% ct_s1 = 0;
% for s1 = [ 1, 6, 2, 3, 5, 4 ]
%     ct_s1 = ct_s1 + 1;
%     ct_s2 = 0;
%     for s2 = [ 1, 6, 2, 3, 5, 4 ]
%         ct_s2 = ct_s2 + 1;
%         t_all_CS_data{ ct_s1, ct_s2 } = all_CS_data{ s1, s2 };
%         t_all_CS_act{ ct_s1, ct_s2 } = all_CS_act{ s1, s2 };
%     end; clear s2 ct_s2
% end; clear s1 ct_s1
% all_CS_data = t_all_CS_data;
% all_CS_act = t_all_CS_act;
% clear t_all_CS_data t_all_CS_act
% 
% % -------------------------------------------------------------------------
% 
% xWidth = 0.03 * [ -1, 1 ];
% markersize_pts = 5;
% linewidth_line = 1;
% color_pts = 0.5 * [ 1, 1, 1 ];
% color_line0 = [ 0, 0, 0 ];
% color_lines = cool( 4 );
% y_lim = [ 0.4, 0.9 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 6
%         pts = transpose( all_acc_data( beh, : ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, :, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 7 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 6 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 6 ], 'xticklabel', { 'Shooting 1', 'Shooting 2', 'Collecting 1', 'Collecting 2', 'Crashing', 'Error' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
% end; clear iter
% 
% % -------------------------------------------------------------------------
% 
% h = 4;
% 
% c_lim = [ 0.975, 1 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, :, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
% end; clear iter
% 

%% Analysis, TW_EEG_Gameplay
% 
% dname = 'TW_EEG_Gameplay';
% 
% fname = [ 'Summary_Data_', dname, '.mat' ];
% 
% load( fname )
% 
% % -------------------------------------------------------------------------
% 
% all_acc_data = all_acc_data( [ 1, 6, 2, 3, 5, 4 ], : );
% all_acc_act = all_acc_act( [ 1, 6, 2, 3, 5, 4 ], :, :, : );
% 
% t_all_CS_data = {};
% t_all_CS_act = {};
% ct_s1 = 0;
% for s1 = [ 1, 6, 2, 3, 5, 4 ]
%     ct_s1 = ct_s1 + 1;
%     ct_s2 = 0;
%     for s2 = [ 1, 6, 2, 3, 5, 4 ]
%         ct_s2 = ct_s2 + 1;
%         t_all_CS_data{ ct_s1, ct_s2 } = all_CS_data{ s1, s2 };
%         t_all_CS_act{ ct_s1, ct_s2 } = all_CS_act{ s1, s2 };
%     end; clear s2 ct_s2
% end; clear s1 ct_s1
% all_CS_data = t_all_CS_data;
% all_CS_act = t_all_CS_act;
% clear t_all_CS_data t_all_CS_act
% 
% % -------------------------------------------------------------------------
% 
% xWidth = 0.03 * [ -1, 1 ];
% markersize_pts = 5;
% linewidth_line = 1;
% color_pts = 0.5 * [ 1, 1, 1 ];
% color_line0 = [ 0, 0, 0 ];
% color_lines = cool( 4 );
% y_lim = [ 0.4, 0.9 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 6
%         pts = transpose( all_acc_data( beh, : ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, :, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 7 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 6 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 6 ], 'xticklabel', { 'Shooting 1', 'Shooting 2', 'Collecting 1', 'Collecting 2', 'Crashing', 'Error' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
% end; clear iter
% 
% % -------------------------------------------------------------------------
% 
% h = 4;
% 
% c_lim = [ 0.975, 1 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, :, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
% end; clear iter
% 

%% Analysis, fMRI_Sternberg
% 
% dname = 'fMRI_Sternberg';
% 
% fname = [ 'Summary_Data_', dname, '.mat' ];
% 
% load( fname )
% 
% % -------------------------------------------------------------------------
% 
% xWidth = 0.03 * [ -1, 1 ];
% markersize_pts = 5;
% linewidth_line = 1;
% color_pts = 0.5 * [ 1, 1, 1 ];
% color_line0 = [ 0, 0, 0 ];
% color_lines = cool( 4 );
% y_lim = [ 0.4, 0.9 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 4
%         pts = transpose( all_acc_data( beh, : ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, :, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 5 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 4 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 4 ], 'xticklabel', { 'Low demand 1', 'Low demand 2', 'High demand', 'Error' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
% end; clear iter
% 
% % -------------------------------------------------------------------------
% 
% h = 4;
% 
% c_lim = [ 0.87, 1 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, :, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
% end; clear iter
% 

%% Analysis, fMRI_Sternberg_woM
% 
% dname = 'fMRI_Sternberg_woM';
% 
% fname = [ 'Summary_Data_', dname, '.mat' ];
% 
% load( fname )
% 
% % -------------------------------------------------------------------------
% 
% xWidth = 0.03 * [ -1, 1 ];
% markersize_pts = 5;
% linewidth_line = 1;
% color_pts = 0.5 * [ 1, 1, 1 ];
% color_line0 = [ 0, 0, 0 ];
% color_lines = cool( 4 );
% y_lim = [ 0.4, 0.9 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 4
%         pts = transpose( all_acc_data( beh, : ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, :, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 5 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 4 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 4 ], 'xticklabel', { 'Low demand 1', 'Low demand 2', 'High demand', 'Error' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
% end; clear iter
% 
% % -------------------------------------------------------------------------
% 
% h = 4;
% 
% c_lim = [ 0.87, 1 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, :, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
% end; clear iter
% 

%% Analysis, CI_Licking
% 
% dname = 'CI_Licking';
% 
% fname = [ 'Summary_Data_', dname, '.mat' ];
% 
% load( fname )
% 
% % -------------------------------------------------------------------------
% 
% xWidth = 0.03 * [ -1, 1 ];
% markersize_pts = 5;
% linewidth_line = 1;
% color_pts = 0.5 * [ 1, 1, 1 ];
% color_line0 = [ 0, 0, 0 ];
% color_lines = cool( 4 );
% y_lim = [ 0.4, 0.9 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 3
%         pts = transpose( all_acc_data( beh, : ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, :, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 4 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 3 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 3 ], 'xticklabel', { 'Left', 'Right', 'Error' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
% end; clear iter
% 
% % -------------------------------------------------------------------------
% 
% h = 4;
% 
% c_lim = [ 0.89, 1 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, :, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
% end; clear iter
% 

%% Analysis, CI_Licking_woM
% 
% dname = 'CI_Licking_woM';
% 
% fname = [ 'Summary_Data_', dname, '.mat' ];
% 
% load( fname )
% 
% % -------------------------------------------------------------------------
% 
% xWidth = 0.03 * [ -1, 1 ];
% markersize_pts = 5;
% linewidth_line = 1;
% color_pts = 0.5 * [ 1, 1, 1 ];
% color_line0 = [ 0, 0, 0 ];
% color_lines = cool( 4 );
% y_lim = [ 0.4, 0.9 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 3
%         pts = transpose( all_acc_data( beh, : ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, :, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 4 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 3 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 3 ], 'xticklabel', { 'Left', 'Right', 'Error' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
% end; clear iter
% 
% % -------------------------------------------------------------------------
% 
% h = 4;
% 
% c_lim = [ 0.89, 1 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, :, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
% end; clear iter
% 

%% Analysis, EEG_Parkinson
% 
% dname = 'EEG_Parkinson';
% 
% fname = [ 'Summary_Data_', dname, '.mat' ];
% 
% load( fname )
% 
% % -------------------------------------------------------------------------
% 
% g_1 = find( P_info( :, 1 ) == 1 );
% g_2 = find( P_info( :, 1 ) == 2 );
% 
% % -------------------------------------------------------------------------
% 
% xWidth = 0.03 * [ -1, 1 ];
% markersize_pts = 5;
% linewidth_line = 1;
% color_pts = 0.5 * [ 1, 1, 1 ];
% color_line0 = [ 0, 0, 0 ];
% color_lines = cool( 4 );
% y_lim = [ 0.4, 0.9 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 3
%         pts = transpose( all_acc_data( beh, g_1 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_1, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 4 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 3 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 3 ], 'xticklabel', { 'Congruent', 'Incongruent', 'Error' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 3
%         pts = transpose( all_acc_data( beh, g_2 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_2, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 4 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 3 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 3 ], 'xticklabel', { 'Congruent', 'Incongruent', 'Error' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
% end; clear iter
% 
% % -------------------------------------------------------------------------
% 
% h = 4;
% 
% c_lim = [ 0.95, 1 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_1, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_2, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
% end; clear iter
% 

%% Analysis, EEG_Parkinson_woM
% 
% dname = 'EEG_Parkinson_woM';
% 
% fname = [ 'Summary_Data_', dname, '.mat' ];
% 
% load( fname )
% 
% % -------------------------------------------------------------------------
% 
% g_1 = find( P_info( :, 1 ) == 1 );
% g_2 = find( P_info( :, 1 ) == 2 );
% 
% % -------------------------------------------------------------------------
% 
% xWidth = 0.03 * [ -1, 1 ];
% markersize_pts = 5;
% linewidth_line = 1;
% color_pts = 0.5 * [ 1, 1, 1 ];
% color_line0 = [ 0, 0, 0 ];
% color_lines = cool( 4 );
% y_lim = [ 0.4, 0.9 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 3
%         pts = transpose( all_acc_data( beh, g_1 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_1, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 4 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 3 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 3 ], 'xticklabel', { 'Congruent', 'Incongruent', 'Error' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 3
%         pts = transpose( all_acc_data( beh, g_2 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_2, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 4 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 3 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 3 ], 'xticklabel', { 'Congruent', 'Incongruent', 'Error' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
% end; clear iter
% 
% % -------------------------------------------------------------------------
% 
% h = 4;
% 
% c_lim = [ 0.95, 1 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_1, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_2, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
% end; clear iter
% 

%% Analysis, TW_EEG_Parkinson
% 
% dname = 'TW_EEG_Parkinson';
% 
% fname = [ 'Summary_Data_', dname, '.mat' ];
% 
% load( fname )
% 
% % -------------------------------------------------------------------------
% 
% g_1 = find( P_info( :, 1 ) == 1 );
% g_2 = find( P_info( :, 1 ) == 2 );
% 
% % -------------------------------------------------------------------------
% 
% xWidth = 0.03 * [ -1, 1 ];
% markersize_pts = 5;
% linewidth_line = 1;
% color_pts = 0.5 * [ 1, 1, 1 ];
% color_line0 = [ 0, 0, 0 ];
% color_lines = cool( 4 );
% y_lim = [ 0.4, 0.9 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 3
%         pts = transpose( all_acc_data( beh, g_1 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_1, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 4 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 3 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 3 ], 'xticklabel', { 'Congruent', 'Incongruent', 'Error' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 3
%         pts = transpose( all_acc_data( beh, g_2 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_2, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 4 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 3 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 3 ], 'xticklabel', { 'Congruent', 'Incongruent', 'Error' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
% end; clear iter
% 
% % -------------------------------------------------------------------------
% 
% h = 4;
% 
% c_lim = [ 0.95, 1 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_1, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_2, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
% end; clear iter
% 

%% Analysis, EEG_Alzheimer
% 
% dname = 'EEG_Alzheimer';
% 
% fname = [ 'Summary_Data_', dname, '.mat' ];
% 
% load( fname )
% 
% % -------------------------------------------------------------------------
% 
% g_1 = find( P_info( :, 1 ) == 1 );
% g_2 = find( P_info( :, 1 ) == 2 );
% g_3 = find( P_info( :, 1 ) == 3 );
% 
% % -------------------------------------------------------------------------
% 
% xWidth = 0.03 * [ -1, 1 ];
% markersize_pts = 5;
% linewidth_line = 1;
% color_pts = 0.5 * [ 1, 1, 1 ];
% color_line0 = [ 0, 0, 0 ];
% color_lines = cool( 4 );
% y_lim = [ 0.4, 0.9 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 2
%         pts = transpose( all_acc_data( beh, g_1 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_1, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 3 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 2 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 2 ], 'xticklabel', { 'Peak', 'Trough' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Global field' )
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 2
%         pts = transpose( all_acc_data( beh, g_2 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_2, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 3 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 2 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 2 ], 'xticklabel', { 'Peak', 'Trough' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Global field' )
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 2
%         pts = transpose( all_acc_data( beh, g_3 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_3, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 3 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 2 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 2 ], 'xticklabel', { 'Peak', 'Trough' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Global field' )
% 
% end; clear iter
% 
% % -------------------------------------------------------------------------
% 
% h = 1;
% 
% c_lim = [ 0.97, 1 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_1, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_2, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_3, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
% end; clear iter
% 

%% Analysis, EEG_Alzheimer_woM
% 
% dname = 'EEG_Alzheimer_woM';
% 
% fname = [ 'Summary_Data_', dname, '.mat' ];
% 
% load( fname )
% 
% % -------------------------------------------------------------------------
% 
% g_1 = find( P_info( :, 1 ) == 1 );
% g_2 = find( P_info( :, 1 ) == 2 );
% g_3 = find( P_info( :, 1 ) == 3 );
% 
% % -------------------------------------------------------------------------
% 
% xWidth = 0.03 * [ -1, 1 ];
% markersize_pts = 5;
% linewidth_line = 1;
% color_pts = 0.5 * [ 1, 1, 1 ];
% color_line0 = [ 0, 0, 0 ];
% color_lines = cool( 4 );
% y_lim = [ 0.4, 0.9 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 2
%         pts = transpose( all_acc_data( beh, g_1 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_1, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 3 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 2 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 2 ], 'xticklabel', { 'Peak', 'Trough' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Global field' )
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 2
%         pts = transpose( all_acc_data( beh, g_2 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_2, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 3 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 2 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 2 ], 'xticklabel', { 'Peak', 'Trough' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Global field' )
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 2
%         pts = transpose( all_acc_data( beh, g_3 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_3, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 3 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 2 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 2 ], 'xticklabel', { 'Peak', 'Trough' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Global field' )
% 
% end; clear iter
% 
% % -------------------------------------------------------------------------
% 
% h = 1;
% 
% c_lim = [ 0.97, 1 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_1, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_2, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_3, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
% end; clear iter
% 

%% Analysis, fMRI_Depression
% 
% dname = 'fMRI_Depression';
% 
% fname = [ 'Summary_Data_', dname, '.mat' ];
% 
% load( fname )
% 
% % -------------------------------------------------------------------------
% 
% g_1 = find( P_info( :, 1 ) == 1 );
% g_2 = find( P_info( :, 1 ) == 2 );
% 
% % -------------------------------------------------------------------------
% 
% xWidth = 0.03 * [ -1, 1 ];
% markersize_pts = 5;
% linewidth_line = 1;
% color_pts = 0.5 * [ 1, 1, 1 ];
% color_line0 = [ 0, 0, 0 ];
% color_lines = cool( 4 );
% y_lim = [ 0.4, 0.9 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 4
%         pts = transpose( all_acc_data( beh, g_1 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_1, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 5 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 4 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 4 ], 'xticklabel', { 'Pos. music', 'Neg. music', 'Pos. non-music', 'Neg. non-music' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 4
%         pts = transpose( all_acc_data( beh, g_2 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_2, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 5 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 4 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 4 ], 'xticklabel', { 'Pos. music', 'Neg. music', 'Pos. non-music', 'Neg. non-music' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
% end; clear iter
% 
% % -------------------------------------------------------------------------
% 
% h = 1;
% 
% c_lim = [ 0.85, 1 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_1, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_2, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
% end; clear iter
% 

%% Analysis, fMRI_Depression_woM
% 
% dname = 'fMRI_Depression_woM';
% 
% fname = [ 'Summary_Data_', dname, '.mat' ];
% 
% load( fname )
% 
% % -------------------------------------------------------------------------
% 
% g_1 = find( P_info( :, 1 ) == 1 );
% g_2 = find( P_info( :, 1 ) == 2 );
% 
% % -------------------------------------------------------------------------
% 
% xWidth = 0.03 * [ -1, 1 ];
% markersize_pts = 5;
% linewidth_line = 1;
% color_pts = 0.5 * [ 1, 1, 1 ];
% color_line0 = [ 0, 0, 0 ];
% color_lines = cool( 4 );
% y_lim = [ 0.4, 0.9 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 4
%         pts = transpose( all_acc_data( beh, g_1 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_1, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 5 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 4 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 4 ], 'xticklabel', { 'Pos. music', 'Neg. music', 'Pos. non-music', 'Neg. non-music' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 4
%         pts = transpose( all_acc_data( beh, g_2 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_2, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 5 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 4 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 4 ], 'xticklabel', { 'Pos. music', 'Neg. music', 'Pos. non-music', 'Neg. non-music' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
% end; clear iter
% 
% % -------------------------------------------------------------------------
% 
% h = 1;
% 
% c_lim = [ 0.85, 1 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_1, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_2, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
% end; clear iter
% 

%% Analysis, fMRI_Schizophrenia
% 
% dname = 'fMRI_Schizophrenia';
% 
% fname = [ 'Summary_Data_', dname, '.mat' ];
% 
% load( fname )
% 
% % -------------------------------------------------------------------------
% 
% P_info = [ P_info( 1 : 10, : ); P_info( 86 : 88, : ); P_info( 11 : 85, : ) ];
% 
% g_1 = find( P_info( :, 1 ) == 1 );
% g_2 = find( P_info( :, 1 ) == 2 );
% g_3 = find( P_info( :, 1 ) == 3 );
% 
% % -------------------------------------------------------------------------
% 
% xWidth = 0.03 * [ -1, 1 ];
% markersize_pts = 5;
% linewidth_line = 1;
% color_pts = 0.5 * [ 1, 1, 1 ];
% color_line0 = [ 0, 0, 0 ];
% color_lines = cool( 4 );
% y_lim = [ 0.4, 0.9 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 3
%         pts = transpose( all_acc_data( beh, g_1 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_1, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 4 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 3 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 3 ], 'xticklabel', { '0-back', '1-back', '2-back' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 3
%         pts = transpose( all_acc_data( beh, g_2 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_2, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 4 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 3 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 3 ], 'xticklabel', { '0-back', '1-back', '2-back' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 3
%         pts = transpose( all_acc_data( beh, g_3 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_3, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 4 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 3 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 3 ], 'xticklabel', { '0-back', '1-back', '2-back' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
% end; clear iter
% 
% % -------------------------------------------------------------------------
% 
% h = 3;
% 
% c_lim = [ 0.93, 1 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_1, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_2, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_3, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
% end; clear iter
% 

%% Analysis, fMRI_Schizophrenia_woM
% 
% dname = 'fMRI_Schizophrenia_woM';
% 
% fname = [ 'Summary_Data_', dname, '.mat' ];
% 
% load( fname )
% 
% % -------------------------------------------------------------------------
% 
% P_info = [ P_info( 1 : 10, : ); P_info( 86 : 88, : ); P_info( 11 : 85, : ) ];
% 
% g_1 = find( P_info( :, 1 ) == 1 );
% g_2 = find( P_info( :, 1 ) == 2 );
% g_3 = find( P_info( :, 1 ) == 3 );
% 
% % -------------------------------------------------------------------------
% 
% xWidth = 0.03 * [ -1, 1 ];
% markersize_pts = 5;
% linewidth_line = 1;
% color_pts = 0.5 * [ 1, 1, 1 ];
% color_line0 = [ 0, 0, 0 ];
% color_lines = cool( 4 );
% y_lim = [ 0.4, 0.9 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 3
%         pts = transpose( all_acc_data( beh, g_1 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_1, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 4 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 3 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 3 ], 'xticklabel', { '0-back', '1-back', '2-back' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 3
%         pts = transpose( all_acc_data( beh, g_2 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_2, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 4 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 3 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 3 ], 'xticklabel', { '0-back', '1-back', '2-back' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     hold on
%     for beh = 1 : 3
%         pts = transpose( all_acc_data( beh, g_3 ) );
%         xRange = beh + xWidth - 0.1;
%         color_line = color_line0;
%         fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         for h = 1 : 4
%             pts = transpose( all_acc_act( beh, g_3, h, iter ) );
%             xRange = beh + xWidth + 0.1 * h;
%             color_line = color_lines( h, : );
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear h
%     end; clear beh
%     plot( [ 0, 4 ], 0.5 * [ 1, 1 ], ':k', 'LineWidth', 1 )
%     set( gca, 'xlim', 0.5 + [ 0, 3 ], 'ylim', y_lim )
%     set( gca, 'xtick', [ 1 : 3 ], 'xticklabel', { '0-back', '1-back', '2-back' } )
%     ylabel( 'Decoding Accuracy' )
%     xlabel( 'Behavior' )
% 
% end; clear iter
% 
% % -------------------------------------------------------------------------
% 
% h = 3;
% 
% c_lim = [ 0.93, 1 ];
% 
% for iter = [ 2, 1 ]
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_1, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_2, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
%     figure( 'position', [ 100, 100, 300, 300 ] )
%     Ls = size( all_CS_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             CS = mean( all_CS_act{ s1, s2 }( :, :, g_3, h, iter ), 3, 'omitnan' );
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end; clear s2
%     end; clear s1
% 
% end; clear iter
% 

%% Classification Results, EEG_Parkinson
% 
% dname = 'EEG_Parkinson';
% 
% fname = [ 'Classification_Results_', dname, '.mat' ];
% 
% load( fname ) 
% 
% compClass = [ 1, 2 ];
% inClass = inClass_12;
% outClass_SVM = outClass_SVM_12;
% outClass_GLM = outClass_GLM_12;
% Perf_SVM_12 = [];
% Perf_GLM_12 = [];
% for hh = 1 : 5
%     Perf_SVM_12( 1, hh ) = mean( inClass == outClass_SVM( :, hh ), 1 );% Accuracy
%     Perf_SVM_12( 2, hh ) = mean( outClass_SVM( inClass == compClass( 2 ), hh ) == compClass( 2 ) );% Sensitivity
%     Perf_SVM_12( 3, hh ) = mean( outClass_SVM( inClass == compClass( 1 ), hh ) == compClass( 1 ) );% Specitivity
%     % Perf_GLM_12( 1, hh ) = mean( inClass == outClass_GLM( :, hh ), 1 );% Accuracy
%     % Perf_GLM_12( 2, hh ) = mean( outClass_GLM( inClass == compClass( 2 ), hh ) == compClass( 2 ) );% Sensitivity
%     % Perf_GLM_12( 3, hh ) = mean( outClass_GLM( inClass == compClass( 1 ), hh ) == compClass( 1 ) );% Specitivity
% end; clear hh
% clear compClass inClass outClass_SVM outClass_GLM
% 

%% Classification Results, TW_EEG_Parkinson
% 
% dname = 'TW_EEG_Parkinson';
% 
% fname = [ 'Classification_Results_', dname, '.mat' ];
% 
% load( fname ) 
% 
% compClass = [ 1, 2 ];
% inClass = inClass_12;
% outClass_SVM = outClass_SVM_12;
% outClass_GLM = outClass_GLM_12;
% Perf_SVM_12 = [];
% Perf_GLM_12 = [];
% for hh = 1 : 5
%     Perf_SVM_12( 1, hh ) = mean( inClass == outClass_SVM( :, hh ), 1 );% Accuracy
%     Perf_SVM_12( 2, hh ) = mean( outClass_SVM( inClass == compClass( 2 ), hh ) == compClass( 2 ) );% Sensitivity
%     Perf_SVM_12( 3, hh ) = mean( outClass_SVM( inClass == compClass( 1 ), hh ) == compClass( 1 ) );% Specitivity
%     % Perf_GLM_12( 1, hh ) = mean( inClass == outClass_GLM( :, hh ), 1 );% Accuracy
%     % Perf_GLM_12( 2, hh ) = mean( outClass_GLM( inClass == compClass( 2 ), hh ) == compClass( 2 ) );% Sensitivity
%     % Perf_GLM_12( 3, hh ) = mean( outClass_GLM( inClass == compClass( 1 ), hh ) == compClass( 1 ) );% Specitivity
% end; clear hh
% clear compClass inClass outClass_SVM outClass_GLM
% 

%% Classification Results, EEG_Alzheimer
% 
% dname = 'EEG_Alzheimer';
% 
% fname = [ 'Classification_Results_', dname, '.mat' ];
% 
% load( fname ) 
% 
% compClass = [ 1, 2 ];
% inClass = inClass_12;
% outClass_SVM = outClass_SVM_12;
% outClass_GLM = outClass_GLM_12;
% Perf_SVM_12 = [];
% Perf_GLM_12 = [];
% for hh = 1 : 5
%     Perf_SVM_12( 1, hh ) = mean( inClass == outClass_SVM( :, hh ), 1 );% Accuracy
%     Perf_SVM_12( 2, hh ) = mean( outClass_SVM( inClass == compClass( 2 ), hh ) == compClass( 2 ) );% Sensitivity
%     Perf_SVM_12( 3, hh ) = mean( outClass_SVM( inClass == compClass( 1 ), hh ) == compClass( 1 ) );% Specitivity
%     % Perf_GLM_12( 1, hh ) = mean( inClass == outClass_GLM( :, hh ), 1 );% Accuracy
%     % Perf_GLM_12( 2, hh ) = mean( outClass_GLM( inClass == compClass( 2 ), hh ) == compClass( 2 ) );% Sensitivity
%     % Perf_GLM_12( 3, hh ) = mean( outClass_GLM( inClass == compClass( 1 ), hh ) == compClass( 1 ) );% Specitivity
% end; clear hh
% clear compClass inClass outClass_SVM outClass_GLM
% clear compClass inClass outClass_SVM outClass_GLM
% 
% compClass = [ 1, 3 ];
% inClass = inClass_13;
% outClass_SVM = outClass_SVM_13;
% outClass_GLM = outClass_GLM_13;
% Perf_SVM_13 = [];
% Perf_GLM_13 = [];
% for hh = 1 : 5
%     Perf_SVM_13( 1, hh ) = mean( inClass == outClass_SVM( :, hh ), 1 );% Accuracy
%     Perf_SVM_13( 2, hh ) = mean( outClass_SVM( inClass == compClass( 2 ), hh ) == compClass( 2 ) );% Sensitivity
%     Perf_SVM_13( 3, hh ) = mean( outClass_SVM( inClass == compClass( 1 ), hh ) == compClass( 1 ) );% Specitivity
%     % Perf_GLM_13( 1, hh ) = mean( inClass == outClass_GLM( :, hh ), 1 );% Accuracy
%     % Perf_GLM_13( 2, hh ) = mean( outClass_GLM( inClass == compClass( 2 ), hh ) == compClass( 2 ) );% Sensitivity
%     % Perf_GLM_13( 3, hh ) = mean( outClass_GLM( inClass == compClass( 1 ), hh ) == compClass( 1 ) );% Specitivity
% end; clear hh
% clear compClass inClass outClass_SVM outClass_GLM
% clear compClass inClass outClass_SVM outClass_GLM
% 

%% Classification Results, fMRI_Depression
% 
% dname = 'fMRI_Depression';
% 
% fname = [ 'Classification_Results_', dname, '.mat' ];
% 
% load( fname ) 
% 
% compClass = [ 1, 2 ];
% inClass = inClass_12;
% outClass_SVM = outClass_SVM_12;
% outClass_GLM = outClass_GLM_12;
% Perf_SVM_12 = [];
% Perf_GLM_12 = [];
% for hh = 1 : 5
%     Perf_SVM_12( 1, hh ) = mean( inClass == outClass_SVM( :, hh ), 1 );% Accuracy
%     Perf_SVM_12( 2, hh ) = mean( outClass_SVM( inClass == compClass( 2 ), hh ) == compClass( 2 ) );% Sensitivity
%     Perf_SVM_12( 3, hh ) = mean( outClass_SVM( inClass == compClass( 1 ), hh ) == compClass( 1 ) );% Specitivity
%     % Perf_GLM_12( 1, hh ) = mean( inClass == outClass_GLM( :, hh ), 1 );% Accuracy
%     % Perf_GLM_12( 2, hh ) = mean( outClass_GLM( inClass == compClass( 2 ), hh ) == compClass( 2 ) );% Sensitivity
%     % Perf_GLM_12( 3, hh ) = mean( outClass_GLM( inClass == compClass( 1 ), hh ) == compClass( 1 ) );% Specitivity
% end; clear hh
% clear compClass inClass outClass_SVM outClass_GLM
% clear compClass inClass outClass_SVM outClass_GLM
% 

%% Classification Results, fMRI_Schizophrenia
% 
% dname = 'fMRI_Schizophrenia';
% 
% fname = [ 'Classification_Results_', dname, '.mat' ];
% 
% load( fname ) 
% 
% compClass = [ 1, 2 ];
% inClass = inClass_12;
% outClass_SVM = outClass_SVM_12;
% outClass_GLM = outClass_GLM_12;
% Perf_SVM_12 = [];
% Perf_GLM_12 = [];
% for hh = 1 : 5
%     Perf_SVM_12( 1, hh ) = mean( inClass == outClass_SVM( :, hh ), 1 );% Accuracy
%     Perf_SVM_12( 2, hh ) = mean( outClass_SVM( inClass == compClass( 2 ), hh ) == compClass( 2 ) );% Sensitivity
%     Perf_SVM_12( 3, hh ) = mean( outClass_SVM( inClass == compClass( 1 ), hh ) == compClass( 1 ) );% Specitivity
%     % Perf_GLM_12( 1, hh ) = mean( inClass == outClass_GLM( :, hh ), 1 );% Accuracy
%     % Perf_GLM_12( 2, hh ) = mean( outClass_GLM( inClass == compClass( 2 ), hh ) == compClass( 2 ) );% Sensitivity
%     % Perf_GLM_12( 3, hh ) = mean( outClass_GLM( inClass == compClass( 1 ), hh ) == compClass( 1 ) );% Specitivity
% end; clear hh
% clear compClass inClass outClass_SVM outClass_GLM
% clear compClass inClass outClass_SVM outClass_GLM
% 
% compClass = [ 1, 3 ];
% inClass = inClass_13;
% outClass_SVM = outClass_SVM_13;
% outClass_GLM = outClass_GLM_13;
% Perf_SVM_13 = [];
% Perf_GLM_13 = [];
% for hh = 1 : 5
%     Perf_SVM_13( 1, hh ) = mean( inClass == outClass_SVM( :, hh ), 1 );% Accuracy
%     Perf_SVM_13( 2, hh ) = mean( outClass_SVM( inClass == compClass( 2 ), hh ) == compClass( 2 ) );% Sensitivity
%     Perf_SVM_13( 3, hh ) = mean( outClass_SVM( inClass == compClass( 1 ), hh ) == compClass( 1 ) );% Specitivity
%     % Perf_GLM_13( 1, hh ) = mean( inClass == outClass_GLM( :, hh ), 1 );% Accuracy
%     % Perf_GLM_13( 2, hh ) = mean( outClass_GLM( inClass == compClass( 2 ), hh ) == compClass( 2 ) );% Sensitivity
%     % Perf_GLM_13( 3, hh ) = mean( outClass_GLM( inClass == compClass( 1 ), hh ) == compClass( 1 ) );% Specitivity
% end; clear hh
% clear compClass inClass outClass_SVM outClass_GLM
% clear compClass inClass outClass_SVM outClass_GLM
% 
