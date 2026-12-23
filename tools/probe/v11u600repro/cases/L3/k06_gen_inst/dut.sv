interface intf;
  logic [3:0] a;
  logic [3:0] b;
  modport mp (input a, output b);
  modport sl (output a, input b);
endinterface
module m (interface.mp bus);
endmodule
module top;
  intf i ();
  if (1) begin : g
    m u (.bus(i));
  end
endmodule
