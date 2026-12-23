class C #(int W = 1);
  time t = 4ns;
  logic [W-1:0] v;
endclass
module top;
C #(3) c;
endmodule
