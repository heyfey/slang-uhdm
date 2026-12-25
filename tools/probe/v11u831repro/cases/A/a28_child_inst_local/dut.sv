class D;
  D next;
endclass

class W #(type T = int);
  D d;
  rand T v;
endclass

module child(output int o);
  initial begin
    W #(int) w;
    o = 1;
  end
endmodule

module top(output int o);
  child c(.o(o));
endmodule
