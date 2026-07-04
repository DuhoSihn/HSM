function centerClusters = getCentersLPG( LPG, nClusters )
% Get, cluster-centers of Local Phase Gradient
% 
% LPG: local phase gradient, ( channel X time X dimension ) real matrix.
% nClusters: the number of clusters.
%
% centerClusters: cluster-centers of Local Phase Gradient, ( channel X dimension X nClusters ) real matrix.

[ N_ch, L_data, N_dim ] = size( LPG );

LPG = reshape( permute( LPG, [ 1, 3, 2 ] ), [ N_ch * N_dim, L_data ] );

% [ ~, centerClusters ] = kmeans( transpose( LPG ), nClusters, 'MaxIter', 100 );
% [ ~, centerClusters ] = kmeans( transpose( LPG ), nClusters, 'MaxIter', 1000 );
[ ~, centerClusters ] = kmeans( transpose( LPG ), nClusters, 'MaxIter', 10000 );

centerClusters = reshape( transpose( centerClusters ), [ N_ch, N_dim, nClusters ] );
