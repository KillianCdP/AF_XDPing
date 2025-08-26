# XDPing - AF_XDP Latency Measurement Tool

This project is a modification of the [AF_XDP example](https://github.com/xdp-project/bpf-examples/blob/main/AF_XDP-example/) from the XDP project, enhanced with latency calculation capabilities.

## Publication

This implementation was developed for the research presented in:

**Killian Castillon du Perron, Dino Lopez Pacheco, Fabrice Huet. Understanding Delays in AF_XDP-based Applications. 2024 IEEE International Conference on Communications (ICC): Next-Generation Networking and Internet Symposium (IEEE ICC'24 - NGNI Symposium), IEEE, Jun 2024, Denver, United States. ⟨hal-04458274v1⟩**

Available at: https://hal.science/hal-04458274v1

## Overview

XDPing extends the original AF_XDP example to include precise latency measurements, enabling detailed analysis of delays in AF_XDP-based applications. This tool was instrumental in understanding the performance characteristics and bottlenecks of AF_XDP implementations.

## Features

- AF_XDP socket implementation based on libxdp
- Precise latency measurement capabilities
- Support for various AF_XDP modes and configurations
- Performance analysis tools for understanding packet processing delays

## Files

- `xdping` - Main executable
- `afxdp_user.c` - AF_XDP userspace implementation
- `xdpsock.c` - XDP socket handling
- `headers/` - Header files and definitions

## Building

```bash
make
```

## Usage

```bash
sudo ./xdping [options]
```

## Citation

If you use this tool in your research, please cite:

```bibtex
@inproceedings{castillon2024understanding,
  title={Understanding Delays in AF_XDP-based Applications},
  author={Castillon du Perron, Killian and Lopez Pacheco, Dino and Huet, Fabrice},
  booktitle={2024 IEEE International Conference on Communications (ICC): Next-Generation Networking and Internet Symposium},
  year={2024},
  organization={IEEE},
  address={Denver, United States}
}
```

## License

This project inherits the license from the original XDP project examples.

## Acknowledgments

Based on the AF_XDP example from the [XDP project](https://github.com/xdp-project/bpf-examples/).
