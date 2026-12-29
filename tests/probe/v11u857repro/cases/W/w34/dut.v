interface ifc;
  logic [3:0] v;
endinterface
module top(input a, output [3:0] z);
  ifc i0();
  assign i0.v = {4{a}};
  assign z = i0.v;
endmodule
