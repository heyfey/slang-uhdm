class D;
  D next;
endclass
class W #(int N = 1);
  D d;
endclass
module top(output int o);
  task automatic t();
    W #(2) w;
  endtask
  initial begin t(); o = 1; end
endmodule
