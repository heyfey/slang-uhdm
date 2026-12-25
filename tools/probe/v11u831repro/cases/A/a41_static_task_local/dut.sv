class D;
  D next;
endclass

class W #(type T = int);
  D d;
  T v;
endclass

class S;
  W #(int) w;
endclass

module top(output int o);
  task t();
    W #(int) w;
  endtask
  initial begin t(); o = 1; end
endmodule
