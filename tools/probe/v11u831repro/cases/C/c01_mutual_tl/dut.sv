typedef class B;
class A;
  B b;
endclass
class B;
  A a;
endclass
class W #(type T = int);
  A x;
endclass
module top(output int o);
  task automatic t();
    W #(int) w;
  endtask
  initial begin t(); o = 1; end
endmodule
