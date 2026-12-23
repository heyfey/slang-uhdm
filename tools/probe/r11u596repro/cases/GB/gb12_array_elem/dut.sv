interface intf;
  logic [3:0] a;
  logic [3:0] b;
  modport mp (input a, output b);
endinterface
module m (interface bus, input logic [3:0] x, output logic [3:0] y);
  assign bus.b = x;
  assign y = bus.a;
endmodule
module top (input logic [3:0] x, output logic [3:0] y);
  intf i [2] ();
  assign i[0].a = x;
  m u (.bus(i[0]), .x(x), .y(y));
endmodule
