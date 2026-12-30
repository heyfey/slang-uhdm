interface ifc;
  logic [7:0] a;
  initial $my_t(a);
endinterface
module top;
  ifc i0();
endmodule
