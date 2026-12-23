class C;
  extern function int f(int x);
endclass
function automatic int C::f(int x);
  int r;
  r = x;
    if (r > 0) begin
      int t;
      t = r - 1;
      r = t;
    end
  return r;
endfunction
module dut(input int a, output int y);
  C c;
  initial begin c = new; end
  assign y = a;
endmodule
