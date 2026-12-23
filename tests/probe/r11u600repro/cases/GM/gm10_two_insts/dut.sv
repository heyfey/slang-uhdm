interface intf;
  logic [3:0] a;
  logic [3:0] b;
  modport mp (input a, output b);
endinterface
module m (interface.mp bus);
  assign bus.b = bus.a;
endmodule
module top;
  intf i ();
  intf j ();
  m u (.bus(i));
  m v (.bus(j));
endmodule
