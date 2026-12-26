# Inverse design of power splitters with a neural network

Give a wanted power ratio and get the shape of a silicon 1 x 2 splitter.

![Output of the example](example.png)

## Background

Simulating a splitter in 3D takes minutes, and a wanted ratio may need thousands of trials. A network trained on 2,816 stored FDTD results per polarisation predicts the two output powers from the junction shape; an optimiser then searches the network.

## Requirements

- Tested with MATLAB R2024b (24.2) on Windows 11. Requires Deep Learning Toolbox (24.2).
- Everything else is in this repository.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

The example trains the network and designs ratios from 0.5 to 0.9.

## Files

| File | Content |
|---|---|
| `design_splitter.m` | Junction shape for a wanted upper/(upper+lower) power ratio. |
| `example.png` | figure made by the example |
| `load_splitter_data.m` | FDTD results for a 1 x 2 silicon power splitter. |
| `network_TE.mat` | data (MATLAB format) |
| `run_example.m` | example |
| `splitter_TE.mat` | data (MATLAB format) |
| `splitter_TM.mat` | data (MATLAB format) |
| `splitter_model.m` | Network prediction made exactly mirror symmetric. |
| `test_tool.m` | automatic checks |
| `train_splitter.m` | Network [upper width, lower width, length] -> [upper, lower] power. |

`splitter_TE.mat` and `splitter_TM.mat` hold results simulated with Lumerical FDTD.

## Functions: inputs and outputs

```text
s = design_splitter(net,ratio,L)
  DESIGN_SPLITTER  Junction shape for a wanted upper/(upper+lower) power ratio.
     L junction length, or [] to optimise it as well. Minimises
     (ratio error)^2*20 + (1 - total power)^2 from many starting points.
     s: a, b half widths (um), L, up, down predicted powers, ratio, loss_dB

d = load_splitter_data(pol)
  LOAD_SPLITTER_DATA  FDTD results for a 1 x 2 silicon power splitter.
     d.X  3 x n: half widths of the junction at its middle above and below the axis
          (0.25-1 um) and junction length (1.6-3.6 um);  d.Y 2 x n: power in the
          upper and lower output guides
     d.use  logical: samples for fitting. Pairs (a,b) and (b,a) are mirror images, so
          both are always put on the same side of the split.

Y = splitter_model(net,X)
  SPLITTER_MODEL  Network prediction made exactly mirror symmetric.

[net,err] = train_splitter(d,hidden,epochs)
  TRAIN_SPLITTER  Network [upper width, lower width, length] -> [upper, lower] power.
```

## Checks

Mirror symmetry of data and model; error on shapes kept out of training (mean 0.007, 95 % below 0.024); designed ratios.

## Limits

Silicon 500 x 220 nm in oxide at 1.55 um and the trained shape range only. Confirm a final design with a full simulation.

## Origin

- Author: G. Alagappan
- Original codes: 2022-01-25 to 2022-02-17
- Rewritten, documented and tested as a stand-alone tool in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2022-01-25 to 2022-02-17; rewritten or packaged in December 2026.

## Please cite

If you use this code in your work, please cite:

- G. Alagappan and C. E. Png, "Deep learning accelerated discovery of photonic power dividers", Nanophotonics 12, 1255 (2023). https://doi.org/10.1515/nanoph-2022-0715

Related work on the same topic, not an exact match to this code:

- G. Alagappan, J. R. Ong, Z. Yang, T. Y. L. Ang, W. Zhao, Y. Jiang, W. Zhang, and C. E. Png, "Leveraging AI in Photonics and Beyond", Photonics 9, 75 (2022). https://doi.org/10.3390/photonics9020075

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.
