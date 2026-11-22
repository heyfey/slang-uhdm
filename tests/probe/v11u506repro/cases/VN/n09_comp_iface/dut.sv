// v11u506 VN/n09_comp_iface: attack grid of pass 506 (computed interface param bare cast).
// The grid and its README: tools/probe/v11u506repro/README.md.
interface ifc #(parameter int A = 3, parameter W = A + 2) (input logic [15:0] a);
  logic [15:0] d;
  always_comb d = W'(a);
endinterface
module dut (input logic [15:0] a, output logic [15:0] o);
  ifc u (.a(a));
  assign o = u.d;
endmodule
