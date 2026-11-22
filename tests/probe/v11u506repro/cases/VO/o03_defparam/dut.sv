// v11u506 VO/o03_defparam: attack grid of pass 506 (defparam override).
// The grid and its README: tools/probe/v11u506repro/README.md.
module sub #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
module dut (input logic [15:0] a, output logic [15:0] o);
  sub u (.a(a), .o(o));
  defparam u.W = 5;
endmodule
