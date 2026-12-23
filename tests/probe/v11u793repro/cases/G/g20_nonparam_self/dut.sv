class nd;
  nd nxt;
endclass
class hl #(type T = int);
  nd n;
  T x;
endclass
module top;
  hl #(int) h;
endmodule
