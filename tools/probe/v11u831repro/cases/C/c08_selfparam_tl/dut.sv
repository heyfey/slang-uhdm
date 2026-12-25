class W #(type T = int);
  W #(T) next;
endclass
module top(output int o);
  task automatic t();
    W #(int) w;
  endtask
  initial begin t(); o = 1; end
endmodule
