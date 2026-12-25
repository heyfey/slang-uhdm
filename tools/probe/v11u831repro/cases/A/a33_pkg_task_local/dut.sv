package p;
  class D;
    D next;
  endclass

  class W #(type T = int);
    D d;
    T v;
  endclass

  task automatic t();
    W #(int) w;
  endtask
endpackage

module top(output int o);
  initial begin p::t(); o = 1; end
endmodule
