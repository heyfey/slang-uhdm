class C;
  function automatic int f(int x);
    int r;
    r = x;
    while (r > 0) begin
      int t;
      t = r - 1;
      r = t;
    end
    return r;
  endfunction
endclass
module dut(input int a, output int y);
  C c;
  initial begin c = new; y = c.f(a); end
endmodule
