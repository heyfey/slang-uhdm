interface intf;
  logic [3:0] a;
  logic [3:0] b;
  modport mp (input a, output b);
  modport sl (output a, input b);
endinterface
module m (interface.mp bus, output logic [3:0] y);
  assign y = bus.a;
endmodule
module top (output logic [3:0] y);
  intf i ();
  m u (.bus(i.mp), .y(y));
endmodule
