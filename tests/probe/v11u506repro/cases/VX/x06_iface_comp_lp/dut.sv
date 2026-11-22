// v11u506 VX/x06_iface_comp_lp: attack grid of pass 506 (interface computed localparam in always).
// The grid and its README: tools/probe/v11u506repro/README.md.
interface ifc #(parameter int A = 3) (input logic [15:0] a);
  localparam int W = A + 4;
  logic [15:0] d;
  always_comb d = W'(a);
endinterface
module dut (input logic [15:0] a, output logic [15:0] o);
  ifc u (.a(a));
  assign o = u.d;
endmodule
