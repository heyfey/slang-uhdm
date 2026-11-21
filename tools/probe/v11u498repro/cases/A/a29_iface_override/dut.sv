package ip9;
  typedef struct packed { logic [3:0] dw; logic [3:0] aw; } bus_t;
endpackage
interface ifc #(parameter ip9::bus_t BC = '{dw: 4'd8, aw: 4'd4});
  logic [3:0] d;
  assign d = BC.aw;
endinterface
module top;
  ifc i0();
  ifc #(.BC('{dw: 4'd2, aw: 4'd6})) i1();
endmodule
