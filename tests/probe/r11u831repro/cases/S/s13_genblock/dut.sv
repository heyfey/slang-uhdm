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
  S dut;
  for (genvar i = 0; i < 2; i++) begin : g
    if (i == 1) begin : h
      initial o = (dut.w == null);
    end
  end
endmodule
