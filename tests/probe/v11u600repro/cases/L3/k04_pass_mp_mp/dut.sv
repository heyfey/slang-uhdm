interface intf;
  logic [3:0] a;
  logic [3:0] b;
  modport mp (input a, output b);
  modport sl (output a, input b);
endinterface
module c (interface.mp q);
endmodule
module m (interface.mp bus);
  c cc (.q(bus));
endmodule
module top;
  intf i ();
  m u (.bus(i));
endmodule
