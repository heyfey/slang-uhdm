interface intf;
  logic [3:0] a;
  logic [3:0] b;
  modport mp (input a, output b);
endinterface
module m (interface bus, input logic [3:0] x, output logic [3:0] y);
  assign bus.b = x;
  assign y = bus.a;
endmodule
module top (input logic [3:0] x, output logic [3:0] y, output logic [3:0] z);
  intf i ();
  intf j ();
  assign i.a = x;
  assign j.a = x;
  m u (.bus(i), .x(x), .y(y));
  m w (.bus(j), .x(x), .y(z));
endmodule
