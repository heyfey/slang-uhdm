// § hpLitIdxElemBitSel518: verifier grid vb case modarr_port (tools/probe/v11u518repro/README.md)
module sub(input logic [7:0] i); logic [7:0] w; assign w = i; endmodule
module top(input logic [7:0] a, output logic y); sub u[2](.i(a)); assign y = u[1].w[4]; endmodule
