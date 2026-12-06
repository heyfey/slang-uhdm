interface ifc #(parameter int W = 8);
  class A #(int N = 6);
    bit [N-1:0] v;
  endclass
endinterface
module top;
  ifc #(4) u();
endmodule
