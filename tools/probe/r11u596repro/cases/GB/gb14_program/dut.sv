interface intf;
  logic [3:0] a;
  logic [3:0] b;
  modport mp (input a, output b);
endinterface
program p (interface bus, input logic [3:0] x);
  assign bus.b = x;
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  intf i ();
  assign i.a = x;
  assign y = i.b;
  p u (.bus(i), .x(x));
endmodule
