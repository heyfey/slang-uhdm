interface intf;
  logic [3:0] a;
  logic [3:0] b;
  modport mp (input a, output b);
  modport sl (output a, input b);
endinterface
module m (interface.sl bus, input logic [3:0] x);
  assign bus.a = x;
endmodule
module top (input logic [3:0] x);
  intf i ();
  m u (i, x);
endmodule
