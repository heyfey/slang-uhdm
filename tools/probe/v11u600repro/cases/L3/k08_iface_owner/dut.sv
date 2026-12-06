interface intf;
  logic [3:0] a;
  logic [3:0] b;
  modport mp (input a, output b);
  modport sl (output a, input b);
endinterface
interface wrap (interface.mp bus);
endinterface
module top;
  intf i ();
  wrap w (.bus(i));
endmodule
