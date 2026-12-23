interface ifc;
  class A #(int N = 1);
    bit [N-1:0] v;
  endclass
  A#(2) h2;
  A#(3) h3;
endinterface
module top;
  ifc u();
endmodule
