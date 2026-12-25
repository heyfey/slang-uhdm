class D;
  D next;
endclass

class W #(type T = int);
  D d;
  rand T v;
endclass

class S;
  W #(int) w;
endclass

module top(output int o);
  assign o = 1;
endmodule
