// § hpLitIdxElemBitSel518: grid iab case modarr_rv_bit (tools/probe/r11u518repro/README.md)
module c(input logic [7:0] x); logic [7:0] w; assign w = x; endmodule
module top(input logic [7:0] x, output logic y); c u[2](.x(x)); assign y = u[1].w[2]; endmodule
