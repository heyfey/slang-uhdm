package pg;
  interface class Gen #(int N = 1);
  endclass
endpackage
class Impl implements pg::Gen#(4);
endclass
module top;
endmodule
