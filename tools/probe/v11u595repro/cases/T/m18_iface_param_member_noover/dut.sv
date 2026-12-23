interface ifc #(parameter int W = 8);
  class A #(int N = W);
    bit [N-1:0] v;
  endclass
endinterface
module top;
  ifc u();
endmodule
