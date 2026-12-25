class D;
  D next;
endclass

class W #(type T = int);
  D d;
  rand T v;
endclass

class S;
  W #(int) w;
endclass

module top(output int o);
  S dut;
  initial begin
    dut.w.randomize();
    o = 1;
  end
endmodule
