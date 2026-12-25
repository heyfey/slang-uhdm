class D;
  D next;
endclass

class W #(type T = int);
  D d;
  T v;
endclass

module top(output int o);
  initial begin
    W #(int) w;
    o = 1;
  end
endmodule
