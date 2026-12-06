interface intf;
  logic [3:0] a;
  modport mp (input a);
endinterface
interface bus;
  logic z;
endinterface
module m (interface.mp bus);
endmodule
module top;
  intf i ();
  m u (.bus(i));
endmodule
