% Analysis_Hierarchy_of_Supported_Modules
% Toy_Dynamics
clear; close all; clc



%% Figure, Decoding (regular_1)
% 
% load( 'Storage_Toy_Dynamics_Data.mat' )
% load( 'Storage_Toy_Dynamics_HSM_Eval_regular_1.mat' )
% 
% iter = 6;
% h = 4;
% 
% % -------------------------------------------------------------------------
% 
% colors = parula( 4 );
% line_width = 2;
% 
% figure( 'Position', [ 100, 100, 300, 300 ] )
% hold on
% plot( acc_data, '-k', 'LineWidth', line_width )
% plot( acc_act_regular_0{ iter, 1 }{ h, 1 }, '-', 'Color', colors( 1, : ), 'LineWidth', line_width )
% plot( acc_act_regular_1{ iter, 1 }{ h, 1 }, '-', 'Color', colors( 2, : ), 'LineWidth', line_width )
% plot( acc_act_regular_2{ iter, 1 }{ h, 1 }, '-', 'Color', colors( 3, : ), 'LineWidth', line_width )
% plot( acc_act_regular_3{ iter, 1 }{ h, 1 }, '-', 'Color', colors( 4, : ), 'LineWidth', line_width )
% set( gca, 'xlim', 0.5 + [ 0, length( acc_data ) ] )
% legend( 'Data', 'No str.', 'No rec.', 'Weak rec.', 'Strong rec.' )
% 
% % -------------------------------------------------------------------------
% 
% colors = parula( 6 );
% line_width = 2;
% 
% figure( 'Position', [ 100, 100, 300, 300 ] )
% hold on
% for iter = 1 : 6
%     % plot( acc_act_regular_0{ iter, 1 }{ h, 1 }, '-', 'Color', colors( iter, : ), 'LineWidth', line_width )
%     % plot( acc_act_regular_1{ iter, 1 }{ h, 1 }, '-', 'Color', colors( iter, : ), 'LineWidth', line_width )
%     % plot( acc_act_regular_2{ iter, 1 }{ h, 1 }, '-', 'Color', colors( iter, : ), 'LineWidth', line_width )
%     plot( acc_act_regular_3{ iter, 1 }{ h, 1 }, '-', 'Color', colors( iter, : ), 'LineWidth', line_width )
% end
% set( gca, 'xlim', 0.5 + [ 0, length( acc_data ) ] )
% legend( ...
%     num2str( 0 * 2 * size( data_regular, 2 ) ), ...
%     num2str( 1 * 2 * size( data_regular, 2 ) ), ...
%     num2str( 2 * 2 * size( data_regular, 2 ) ), ...
%     num2str( 3 * 2 * size( data_regular, 2 ) ), ...
%     num2str( 4 * 2 * size( data_regular, 2 ) ), ...
%     num2str( 5 * 2 * size( data_regular, 2 ) ) )
% 

%% Figure, Decoding (random_1)
% 
% load( 'Storage_Toy_Dynamics_Data.mat' )
% load( 'Storage_Toy_Dynamics_HSM_Eval_random_1.mat' )
% 
% iter = 6;
% h = 4;
% 
% % -------------------------------------------------------------------------
% 
% colors = parula( 4 );
% line_width = 2;
% 
% figure( 'Position', [ 100, 100, 300, 300 ] )
% hold on
% plot( acc_data, '-k', 'LineWidth', line_width )
% plot( acc_act_random_0{ iter, 1 }{ h, 1 }, '-', 'Color', colors( 1, : ), 'LineWidth', line_width )
% plot( acc_act_random_1{ iter, 1 }{ h, 1 }, '-', 'Color', colors( 2, : ), 'LineWidth', line_width )
% plot( acc_act_random_2{ iter, 1 }{ h, 1 }, '-', 'Color', colors( 3, : ), 'LineWidth', line_width )
% plot( acc_act_random_3{ iter, 1 }{ h, 1 }, '-', 'Color', colors( 4, : ), 'LineWidth', line_width )
% set( gca, 'xlim', 0.5 + [ 0, length( acc_data ) ] )
% legend( 'Data', 'No str.', 'No rec.', 'Weak rec.', 'Strong rec.' )
% 
% % -------------------------------------------------------------------------
% 
% colors = parula( 6 );
% line_width = 2;
% 
% figure( 'Position', [ 100, 100, 300, 300 ] )
% hold on
% for iter = 1 : 6
%     % plot( acc_act_random_0{ iter, 1 }{ h, 1 }, '-', 'Color', colors( iter, : ), 'LineWidth', line_width )
%     % plot( acc_act_random_1{ iter, 1 }{ h, 1 }, '-', 'Color', colors( iter, : ), 'LineWidth', line_width )
%     % plot( acc_act_random_2{ iter, 1 }{ h, 1 }, '-', 'Color', colors( iter, : ), 'LineWidth', line_width )
%     plot( acc_act_random_3{ iter, 1 }{ h, 1 }, '-', 'Color', colors( iter, : ), 'LineWidth', line_width )
% end
% set( gca, 'xlim', 0.5 + [ 0, length( acc_data ) ] )
% legend( ...
%     num2str( 0 * 2 * size( data_random, 2 ) ), ...
%     num2str( 1 * 2 * size( data_random, 2 ) ), ...
%     num2str( 2 * 2 * size( data_random, 2 ) ), ...
%     num2str( 3 * 2 * size( data_random, 2 ) ), ...
%     num2str( 4 * 2 * size( data_random, 2 ) ), ...
%     num2str( 5 * 2 * size( data_random, 2 ) ) )
% 

%% Figure, Dynamics (regular_1)
% 
% load( 'Storage_Toy_Dynamics_Data.mat' )
% load( 'Storage_Toy_Dynamics_HSM_Eval_regular_1.mat' )
% 
% % -------------------------------------------------------------------------
% 
% colors = turbo( ( 2 * varsT_regular.nBins ) + 2 );
% colors = colors( 2 : end - 1, : );
% line_width = 2;
% 
% mm = 1;% 1: mean, 2: median
% 
% % -------------------------------------------------------------------------
% 
% h = 2;
% 
% figure( 'Position', [ 100, 100, 300, 300 ] )
% hold on
% for seqs = 1 : 2 * varsT_regular.nBins
%     plot3( proj_data{ mm, seqs }( 1, : ), proj_data{ mm, seqs }( 2, : ), proj_data{ mm, seqs }( 3, : ), 'Color', colors( seqs, : ), 'LineWidth', line_width )
% end; clear seqs
% 
% proj_act = proj_act_regular_0;
% figure( 'Position', [ 100, 100, 300, 300 ] )
% hold on
% for seqs = 1 : 2 * varsT_regular.nBins
%     plot3( proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 1, : ), proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 2, : ), proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 3, : ), 'Color', colors( seqs, : ), 'LineWidth', line_width )
% end; clear seqs
% 
% proj_act = proj_act_regular_1;
% figure( 'Position', [ 100, 100, 300, 300 ] )
% hold on
% for seqs = 1 : 2 * varsT_regular.nBins
%     plot3( proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 1, : ), proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 2, : ), proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 3, : ), 'Color', colors( seqs, : ), 'LineWidth', line_width )
% end; clear seqs
% 
% proj_act = proj_act_regular_2;
% figure( 'Position', [ 100, 100, 300, 300 ] )
% hold on
% for seqs = 1 : 2 * varsT_regular.nBins
%     plot3( proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 1, : ), proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 2, : ), proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 3, : ), 'Color', colors( seqs, : ), 'LineWidth', line_width )
% end; clear seqs
% 
% proj_act = proj_act_regular_3;
% figure( 'Position', [ 100, 100, 300, 300 ] )
% hold on
% for seqs = 1 : 2 * varsT_regular.nBins
%     plot3( proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 1, : ), proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 2, : ), proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 3, : ), 'Color', colors( seqs, : ), 'LineWidth', line_width )
% end; clear seqs
% 
% % -------------------------------------------------------------------------
% 
% h = 4;
% 
% figure( 'Position', [ 100, 100, 900, 600 ] )
% for iter = 1 : 6
%     subplot( 2, 3, iter )
%     hold on
%     for seqs = 1 : 2 * varsT_regular.nBins
%         % plot3( proj_act_regular_0{ iter, 1 }{ h, 1 }{ mm, seqs }( 1, : ), proj_act_regular_0{ iter, 1 }{ h, 1 }{ mm, seqs }( 2, : ), proj_act_regular_0{ iter, 1 }{ h, 1 }{ mm, seqs }( 3, : ), 'Color', colors( seqs, : ), 'LineWidth', line_width )
%         % plot3( proj_act_regular_1{ iter, 1 }{ h, 1 }{ mm, seqs }( 1, : ), proj_act_regular_1{ iter, 1 }{ h, 1 }{ mm, seqs }( 2, : ), proj_act_regular_1{ iter, 1 }{ h, 1 }{ mm, seqs }( 3, : ), 'Color', colors( seqs, : ), 'LineWidth', line_width )
%         % plot3( proj_act_regular_2{ iter, 1 }{ h, 1 }{ mm, seqs }( 1, : ), proj_act_regular_2{ iter, 1 }{ h, 1 }{ mm, seqs }( 2, : ), proj_act_regular_2{ iter, 1 }{ h, 1 }{ mm, seqs }( 3, : ), 'Color', colors( seqs, : ), 'LineWidth', line_width )
%         plot3( proj_act_regular_3{ iter, 1 }{ h, 1 }{ mm, seqs }( 1, : ), proj_act_regular_3{ iter, 1 }{ h, 1 }{ mm, seqs }( 2, : ), proj_act_regular_3{ iter, 1 }{ h, 1 }{ mm, seqs }( 3, : ), 'Color', colors( seqs, : ), 'LineWidth', line_width )
%     end; clear seqs
%     title( [ num2str( ( iter - 1 ) * 2 * size( data_regular, 2 ) ) ] )
% end
% 

%% Figure, Dynamics (random_1)
% 
% load( 'Storage_Toy_Dynamics_Data.mat' )
% load( 'Storage_Toy_Dynamics_HSM_Eval_random_1.mat' )
% 
% % -------------------------------------------------------------------------
% 
% colors = turbo( ( 2 * varsT_random.nBins ) + 2 );
% colors = colors( 2 : end - 1, : );
% line_width = 2;
% 
% mm = 1;% 1: mean, 2: median
% 
% % -------------------------------------------------------------------------
% 
% h = 2;
% 
% figure( 'Position', [ 100, 100, 300, 300 ] )
% hold on
% for seqs = 1 : 2 * varsT_random.nBins
%     plot3( proj_data{ mm, seqs }( 1, : ), proj_data{ mm, seqs }( 2, : ), proj_data{ mm, seqs }( 3, : ), 'Color', colors( seqs, : ), 'LineWidth', line_width )
% end; clear seqs
% 
% proj_act = proj_act_random_0;
% figure( 'Position', [ 100, 100, 300, 300 ] )
% hold on
% for seqs = 1 : 2 * varsT_random.nBins
%     plot3( proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 1, : ), proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 2, : ), proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 3, : ), 'Color', colors( seqs, : ), 'LineWidth', line_width )
% end; clear seqs
% 
% proj_act = proj_act_random_1;
% figure( 'Position', [ 100, 100, 300, 300 ] )
% hold on
% for seqs = 1 : 2 * varsT_random.nBins
%     plot3( proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 1, : ), proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 2, : ), proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 3, : ), 'Color', colors( seqs, : ), 'LineWidth', line_width )
% end; clear seqs
% 
% proj_act = proj_act_random_2;
% figure( 'Position', [ 100, 100, 300, 300 ] )
% hold on
% for seqs = 1 : 2 * varsT_random.nBins
%     plot3( proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 1, : ), proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 2, : ), proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 3, : ), 'Color', colors( seqs, : ), 'LineWidth', line_width )
% end; clear seqs
% 
% proj_act = proj_act_random_3;
% figure( 'Position', [ 100, 100, 300, 300 ] )
% hold on
% for seqs = 1 : 2 * varsT_random.nBins
%     plot3( proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 1, : ), proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 2, : ), proj_act{ 1, 1 }{ h, 1 }{ mm, seqs }( 3, : ), 'Color', colors( seqs, : ), 'LineWidth', line_width )
% end; clear seqs
% 
% % -------------------------------------------------------------------------
% 
% h = 4;
% 
% figure( 'Position', [ 100, 100, 900, 600 ] )
% for iter = 1 : 6
%     subplot( 2, 3, iter )
%     hold on
%     for seqs = 1 : 2 * varsT_random.nBins
%         % plot3( proj_act_random_0{ iter, 1 }{ h, 1 }{ mm, seqs }( 1, : ), proj_act_random_0{ iter, 1 }{ h, 1 }{ mm, seqs }( 2, : ), proj_act_random_0{ iter, 1 }{ h, 1 }{ mm, seqs }( 3, : ), 'Color', colors( seqs, : ), 'LineWidth', line_width )
%         % plot3( proj_act_random_1{ iter, 1 }{ h, 1 }{ mm, seqs }( 1, : ), proj_act_random_1{ iter, 1 }{ h, 1 }{ mm, seqs }( 2, : ), proj_act_random_1{ iter, 1 }{ h, 1 }{ mm, seqs }( 3, : ), 'Color', colors( seqs, : ), 'LineWidth', line_width )
%         % plot3( proj_act_random_2{ iter, 1 }{ h, 1 }{ mm, seqs }( 1, : ), proj_act_random_2{ iter, 1 }{ h, 1 }{ mm, seqs }( 2, : ), proj_act_random_2{ iter, 1 }{ h, 1 }{ mm, seqs }( 3, : ), 'Color', colors( seqs, : ), 'LineWidth', line_width )
%         plot3( proj_act_random_3{ iter, 1 }{ h, 1 }{ mm, seqs }( 1, : ), proj_act_random_3{ iter, 1 }{ h, 1 }{ mm, seqs }( 2, : ), proj_act_random_3{ iter, 1 }{ h, 1 }{ mm, seqs }( 3, : ), 'Color', colors( seqs, : ), 'LineWidth', line_width )
%     end; clear seqs
%     title( [ num2str( ( iter - 1 ) * 2 * size( data_random, 2 ) ) ] )
% end
% 

%% Figure, Similarity (regular_1)
% 
% load( 'Storage_Toy_Dynamics_Data.mat' )
% load( 'Storage_Toy_Dynamics_HSM_Eval_regular_1.mat' )
% 
% % -------------------------------------------------------------------------
% 
% mm = 1;% 1: mean, 2: median
% 
% c_lim = [ 0.7, 1 ];
% 
% h = 4;
% k = 1;
% r = 1;
% iter = 6;
% 
% figure( 'position', [ 0, 0, 1000, 1000 ] )
% % mAct = m_data;
% % mAct = m_act_regular_0{ iter, r }{ h, k };
% % mAct = m_act_regular_1{ iter, r }{ h, k };
% % mAct = m_act_regular_2{ iter, r }{ h, k };
% mAct = m_act_regular_3{ iter, r }{ h, k };
% Ls = size( mAct, 2 );
% for s1 = 1 : Ls
%     for s2 = 1 : Ls
%         a1 = mAct{ mm, s1 };
%         a2 = mAct{ mm, s2 };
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
% % -------------------------------------------------------------------------
% 
% % mAct = m_data;
% % mAct = m_act_regular_0{ iter, r }{ h, k };
% % mAct = m_act_regular_1{ iter, r }{ h, k };
% % mAct = m_act_regular_2{ iter, r }{ h, k };
% mAct = m_act_regular_3{ iter, r }{ h, k };
% 
% CSs = [];
% Ls = size( mAct, 2 );
% for s1 = 1 : Ls
%     CSt = [];
%     for s2 = 1 : Ls
%         a1 = mAct{ mm, s1 };
%         a2 = mAct{ mm, s2 };
%         a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%         a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%         CS = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
%         CSt = [ CSt, CS ];
%     end
%     CSs = [ CSs; CSt ];
% end
% Lt = size( CS, 1 );
% 
% [ embedding, scaled_eigval ] = diffusion_mapping( CSs, 3, 0.5, 0 );
% 
% CSe = [];% [ time X condition ]
% for s1 = 1 : Ls
%     CSe = [ CSe, embedding( ( s1 - 1 ) * Lt + [ 1 : Lt ], 1 ) ];
% end
% if h == 3 || h == 2, CSe = -CSe; end
% 
% c_lim = max( abs( CSe( : ) ), [], 1 ) * [ -1, 1 ];
% 
% figure
% imagesc( CSe, c_lim )
% colormap( gca, turbo )
% colorbar
% ylabel( 'Time' )
% xlabel( 'Condition' )
% 

%% Figure, Similarity (random_1)
% 
% load( 'Storage_Toy_Dynamics_Data.mat' )
% load( 'Storage_Toy_Dynamics_HSM_Eval_random_1.mat' )
% 
% % -------------------------------------------------------------------------
% 
% mm = 1;% 1: mean, 2: median
% 
% c_lim = [ 0.7, 1 ];
% 
% h = 1;
% k = 1;
% r = 1;
% iter = 6;
% 
% figure( 'position', [ 0, 0, 1000, 1000 ] )
% % mAct = m_data;
% % mAct = m_act_random_0{ iter, r }{ h, k };
% % mAct = m_act_random_1{ iter, r }{ h, k };
% % mAct = m_act_random_2{ iter, r }{ h, k };
% mAct = m_act_random_3{ iter, r }{ h, k };
% Ls = size( mAct, 2 );
% for s1 = 1 : Ls
%     for s2 = 1 : Ls
%         a1 = mAct{ mm, s1 };
%         a2 = mAct{ mm, s2 };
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
% % -------------------------------------------------------------------------
% 
% % mAct = m_data;
% % mAct = m_act_random_0{ iter, r }{ h, k };
% % mAct = m_act_random_1{ iter, r }{ h, k };
% % mAct = m_act_random_2{ iter, r }{ h, k };
% mAct = m_act_random_3{ iter, r }{ h, k };
% 
% CSs = [];
% Ls = size( mAct, 2 );
% for s1 = 1 : Ls
%     CSt = [];
%     for s2 = 1 : Ls
%         a1 = mAct{ mm, s1 };
%         a2 = mAct{ mm, s2 };
%         a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%         a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%         CS = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
%         CSt = [ CSt, CS ];
%     end
%     CSs = [ CSs; CSt ];
% end
% Lt = size( CS, 1 );
% 
% [ embedding, scaled_eigval ] = diffusion_mapping( CSs, 3, 0.5, 0 );
% 
% CSe = [];% [ time X condition ]
% for s1 = 1 : Ls
%     CSe = [ CSe, embedding( ( s1 - 1 ) * Lt + [ 1 : Lt ], 1 ) ];
% end
% 
% c_lim = max( abs( CSe( : ) ), [], 1 ) * [ -1, 1 ];
% 
% figure
% imagesc( CSe, c_lim )
% colormap( gca, turbo )
% colorbar
% ylabel( 'Time' )
% xlabel( 'Condition' )
% 

%% Figure, Modularity (regular_1)
% 
% load( 'Storage_Toy_Dynamics_Data.mat' )
% load( 'Storage_Toy_Dynamics_HSM_Eval_regular_1.mat' )
% 
% % -------------------------------------------------------------------------
% 
% mm = 1;% 1: mean, 2: median
% 
% c_lim = [ 0, 0.7 ];
% 
% % h = 4;
% k = 1;
% r = 1;
% iter = 6;
% 
% figure( 'position', [ 100, 100, 800, 200 ] )
% for h = 1 : 4
%     % mAct = m_data;
%     % mAct = m_act_regular_0{ iter, r }{ h, k };
%     % mAct = m_act_regular_1{ iter, r }{ h, k };
%     % mAct = m_act_regular_2{ iter, r }{ h, k };
%     mAct = m_act_regular_3{ iter, r }{ h, k };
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

%% Figure, Modularity (random_1)
% 
% load( 'Storage_Toy_Dynamics_Data.mat' )
% load( 'Storage_Toy_Dynamics_HSM_Eval_random_1.mat' )
% 
% % -------------------------------------------------------------------------
% 
% mm = 1;% 1: mean, 2: median
% 
% c_lim = [ 0, 0.7 ];
% 
% % h = 4;
% k = 1;
% r = 1;
% iter = 6;
% 
% figure( 'position', [ 100, 100, 800, 200 ] )
% for h = 1 : 4
%     % mAct = m_data;
%     % mAct = m_act_random_0{ iter, r }{ h, k };
%     % mAct = m_act_random_1{ iter, r }{ h, k };
%     % mAct = m_act_random_2{ iter, r }{ h, k };
%     mAct = m_act_random_3{ iter, r }{ h, k };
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

%% Figure, Similarity of Selective units (regular_1)
% 
% load( 'Storage_Toy_Dynamics_Data.mat' )
% load( 'Storage_Toy_Dynamics_HSM_Eval_regular_1.mat' )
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
% iter = 6;
% 
% figure( 'position', [ 0, 0, 1000, 1000 ] )
% % mAct = m_data;
% % mAct = m_act_regular_0{ iter, r }{ h, k };
% % mAct = m_act_regular_1{ iter, r }{ h, k };
% % mAct = m_act_regular_2{ iter, r }{ h, k };
% mAct = m_act_regular_3{ iter, r }{ h, k };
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

%% Figure, Similarity of Selective units (random_1)
% 
% load( 'Storage_Toy_Dynamics_Data.mat' )
% load( 'Storage_Toy_Dynamics_HSM_Eval_random_1.mat' )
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
% iter = 6;
% 
% figure( 'position', [ 0, 0, 1000, 1000 ] )
% % mAct = m_data;
% % mAct = m_act_random_0{ iter, r }{ h, k };
% % mAct = m_act_random_1{ iter, r }{ h, k };
% % mAct = m_act_random_2{ iter, r }{ h, k };
% mAct = m_act_random_3{ iter, r }{ h, k };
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
