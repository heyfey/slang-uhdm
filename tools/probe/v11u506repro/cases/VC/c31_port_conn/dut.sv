// v11u506 VC/c31_port_conn: attack grid of pass 506 (cast in a port connection).
// The grid and its README: tools/probe/v11u506repro/README.md.
module sub (input logic [15:0] x, output logic [15:0] y);
  assign y = x;
endmodule
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  sub u (.x(W'(a)), .y(o));
endmodule
