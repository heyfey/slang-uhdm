package iq;
  typedef struct packed { logic [3:0] dw; logic [3:0] aw; } bus_t;
endpackage
interface ifc #(parameter iq::bus_t BC = '{dw: 4'd8, aw: 4'd4});
  localparam int AW = BC.aw;
  logic [31:0] d;
  assign d = AW;
endinterface
module top; ifc i0(); ifc #(.BC('{dw: 4'd2, aw: 4'd6})) i1(); endmodule
