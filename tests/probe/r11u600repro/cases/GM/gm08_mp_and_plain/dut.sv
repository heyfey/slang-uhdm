interface intf;
  logic [3:0] a;
  logic [3:0] b;
  modport mp (input a, output b);
endinterface
module m (interface.mp bus, interface pb, input logic [3:0] x, output logic [3:0] y);
  assign bus.b = x;
  assign y = pb.a;
endmodule
module top (input logic [3:0] x, output logic [3:0] y);
  intf i ();
  intf j ();
  assign i.a = x;
  m u (.bus(i), .pb(j), .x(x), .y(y));
endmodule
