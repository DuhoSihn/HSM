function LPG = getLPG( data, chanlocs, NN )
% Get, Local Phase Gradient
% 
% data: Hilbert transformed data, ( channel X time ) complex matrix.
% chanlocs: channel locations, ( channel X dimension ) real matrix.
% NN: Nearest Neighbor channels.
%
% LPG: local phase gradient

L_data = size( data, 2 );
[ N_ch, N_dim ] = size( chanlocs );

% distance between electrodes
elec_dist = squeeze( sqrt( sum( ( chanlocs - permute( chanlocs, [ 3, 2, 1 ] ) ) .^ 2, 2 ) ) );
elec_dist( logical( eye( N_ch ) ) ) = nan;

elec_NN = nan( N_ch, NN );% Nearest electrodes
for ch = 1 : N_ch
    [ ~, sort_idx ] = sort( elec_dist( ch, : ), 2 );
    elec_NN( ch, : ) = sort_idx( 1 : NN );
end
elec_v = nan( N_ch, NN, N_dim );% vectors from origins to Nearest electrodes
for ch = 1 : N_ch
    v = chanlocs( elec_NN( ch, : ), : ) - chanlocs( ch, : );
    v = v ./ sqrt( sum( v .^ 2, 2 ) );
    elec_v( ch, :, : ) = permute( v, [ 3, 1, 2 ] );
end

LPG = nan( N_ch, L_data, N_dim );
% parfor ch = 1 : N_ch
%     % phase difference
%     ph_diff = angle( exp( 1i * ( angle( data( elec_NN( ch, : ), : ) ) ) ) ./ exp( 1i * ( angle( data( ch, : ) ) ) ) );
%     for t = 1 : L_data
%         for d = 1 : N_dim
%             % Local phase gradient
%             LPG( ch, t, d ) = corr( ph_diff( :, t ), transpose( elec_v( ch, :, d ) ), 'rows', 'complete' );
%         end
%     end
% end
for ch = 1 : N_ch
    % phase difference
    ph_diff = angle( exp( 1i * ( angle( data( elec_NN( ch, : ), : ) ) ) ) ./ exp( 1i * ( angle( data( ch, : ) ) ) ) );
    % standardized phase difference
    ph_diff = ( ph_diff - mean( ph_diff, 1, 'omitnan' ) ) ./ std( ph_diff, 1, 1, 'omitnan' );
    for d = 1 : N_dim
        % position difference
        pos_diff = transpose( elec_v( ch, :, d ) );
        % standardized position difference
        pos_diff = ( pos_diff - mean( pos_diff, 1, 'omitnan' ) ) ./ std( pos_diff, 1, 1, 'omitnan' );
        % Local phase gradient
        LPG( ch, :, d ) = mean( ph_diff .* pos_diff, 1, 'omitnan' );% Pearson correlation
    end
end
