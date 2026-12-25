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
  endtask
  initial begin t(); o = 1; end
endmodule
