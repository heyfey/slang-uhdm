// v11u506 VX/x01_iface_port_fold: attack grid of pass 506 (interface-port dotted cast of a literal).
// The grid and its README: tools/probe/v11u506repro/README.md.
interface ifc #(parameter int W = 8);
  logic [15:0] d;
endinterface
module m (ifc bus, output logic [15:0] o);
  assign o = bus.W'(16'h1ff);
endmodule
module dut (output logic [15:0] o);
  ifc #(.W(4)) u ();
  m mm (.bus(u), .o(o));
endmodule
