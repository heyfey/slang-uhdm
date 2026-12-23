// v11u506 VI/i02_iface_always: attack grid of pass 506 (interface always_comb cast).
// The grid and its README: tools/probe/v11u506repro/README.md.
interface ifc #(parameter int W = 8) (input logic [15:0] a);
  logic [15:0] d;
  always_comb d = W'(a);
endinterface
module dut (input logic [15:0] a, output logic [15:0] o);
  ifc u (.a(a));
  assign o = u.d;
endmodule
