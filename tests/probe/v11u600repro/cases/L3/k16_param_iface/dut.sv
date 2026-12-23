interface intf #(parameter int W = 4);
  logic [W-1:0] a;
  modport mp (input a);
endinterface
module m (interface.mp bus);
endmodule
module top;
  intf #(.W(6)) i ();
  intf #(.W(8)) j ();
  m u (.bus(i));
  m v (.bus(j));
endmodule
