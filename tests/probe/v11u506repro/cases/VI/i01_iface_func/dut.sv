// v11u506 VI/i01_iface_func: attack grid of pass 506 (interface function cast).
// The grid and its README: tools/probe/v11u506repro/README.md.
interface ifc #(parameter int W = 8);
  logic [15:0] d;
  function automatic logic [15:0] f(input logic [15:0] x); return W'(x); endfunction
endinterface
module dut (input logic [15:0] a, output logic [15:0] o);
  ifc #(.W(4)) u ();
  assign u.d = a;
  assign o = u.f(a);
endmodule
