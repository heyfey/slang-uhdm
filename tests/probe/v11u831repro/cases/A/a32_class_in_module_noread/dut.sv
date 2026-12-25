class D;
  D next;
endclass

class W #(type T = int);
  D d;
  rand T v;
endclass

module top(output int o);
  class S;
    W #(int) w;
  endclass
  assign o = 1;
endmodule
