interface intf;
  logic [3:0] a;
  logic [3:0] b;
  modport mp (input a, output b);
endinterface
program pg (interface.mp bus, input logic [3:0] x);
  initial bus.b = x;
endprogram
module top (input logic [3:0] x);
  intf i ();
  pg u (.bus(i), .x(x));
endmodule
