module m(input int a, output int y);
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
  assign y = f(a);
endmodule
module dut(input int a, output int y, output int z);
  m u0(.a(a), .y(y));
  m u1(.a(a), .y(z));
endmodule
