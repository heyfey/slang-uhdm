interface intf;
  logic [3:0] a;
  logic [3:0] b;
  modport mp (input a, output b);
endinterface
module m (interface bus, interface bus2, input logic [3:0] x, output logic [3:0] y);
  assign bus.b = x;
  assign y = bus2.a;
endmodule
module top (input logic [3:0] x, output logic [3:0] y);
  intf i ();
  intf j ();
  assign i.a = x;
  assign j.a = x;
  m u (.bus(i), .bus2(j), .x(x), .y(y));
endmodule
