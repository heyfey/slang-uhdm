interface intf;
  logic [3:0] a;
  logic [3:0] b;
  modport mp (input a, output b);
endinterface
module m (interface bus, input logic [3:0] x, output logic [3:0] y);
  assign bus.b = x;
  assign y = bus.a;
endmodule
module mid (interface pb, input logic [3:0] x, output logic [3:0] y);
  intf j ();
  assign j.a = pb.a;
  m u (.bus(j), .x(x), .y(y));
endmodule
module top (input logic [3:0] x, output logic [3:0] y);
  intf i ();
  assign i.a = x;
  mid v (.pb(i), .x(x), .y(y));
endmodule
