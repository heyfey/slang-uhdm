class W #(type T = int) extends B;
endclass
class B;
  W #(int) back;
endclass
module top(output int o);
  task automatic t();
    W #(int) w;
  endtask
  initial begin t(); o = 1; end
endmodule
