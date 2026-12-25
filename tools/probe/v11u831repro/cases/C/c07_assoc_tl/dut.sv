class D;
  D next[int];
endclass
class W #(type T = int);
  D d;
endclass
module top(output int o);
  task automatic t();
    W #(int) w;
  endtask
  initial begin t(); o = 1; end
endmodule
