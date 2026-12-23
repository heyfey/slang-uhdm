// v11u506 VI/i07_iface_port_param: attack grid of pass 506 (interface port param dotted cast).
// The grid and its README: tools/probe/v11u506repro/README.md.
interface ifc #(parameter int W = 8);
  logic [15:0] d;
endinterface
module m (ifc bus, input logic [15:0] a, output logic [15:0] o);
  assign o = bus.W'(a);
endmodule
module dut (input logic [15:0] a, output logic [15:0] o);
  ifc #(.W(4)) u ();
  m mm (.bus(u), .a(a), .o(o));
endmodule
