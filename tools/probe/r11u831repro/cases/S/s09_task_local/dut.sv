class D;
  D next;
endclass

class W #(type T = int);
  D d;
  T v;
endclass

module top(output int o);
  task automatic t();
    W #(int) w;
    o = (w == null);
  endtask
  initial t();
endmodule
