interface bus;
  logic v;
endinterface
module leaf(bus b, input logic e);
  assign b.v = e;
endmodule
module top(input logic e);
  bus w [1:0] ();
  leaf u [1:0] (w, e);
endmodule
