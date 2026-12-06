interface intf;
  logic [3:0] a;
  logic [3:0] b;
  modport mp (input a, output b);
endinterface
module m (interface.mp bus);
endmodule
module top;
  intf i ();
  m u (.bus(i));
endmodule
