// v11u506 VN/n03_noddefault: attack grid of pass 506 (default-less param bare cast).
// The grid and its README: tools/probe/v11u506repro/README.md.
module sub #(parameter W) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
module dut (input logic [15:0] a, output logic [15:0] o);
  sub #(.W(5)) u (.a(a), .o(o));
endmodule
