interface intf;
  logic [3:0] a;
  logic [3:0] b;
  modport mp (input a, output b);
endinterface
module m (interface.mp intf, input logic [3:0] x, output logic [3:0] y);
  assign intf.b = x;
  assign y = intf.a;
endmodule
module top (input logic [3:0] x, output logic [3:0] y);
  intf i ();
  assign i.a = x;
  m u (.intf(i), .x(x), .y(y));
endmodule
