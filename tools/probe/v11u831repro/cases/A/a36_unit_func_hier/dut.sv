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

function automatic bit isnull(S s);
  return s.w == null;
endfunction

module top(output int o);
  S dut;
  initial o = isnull(dut);
endmodule
