typedef class D;
typedef D dt;
class D;
  dt next;
endclass
class W #(type T = int);
  dt d;
endclass
module top(output int o);
  task automatic t();
    W #(int) w;
  endtask
  initial begin t(); o = 1; end
endmodule
