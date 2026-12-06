module m #(parameter int P = 1)(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x + P;
    if (r > 0) begin
      int t;
      t = r - 1;
      r = t;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
module dut(input int a, output int y, output int z);
  m #(1) u1(a, y);
  m #(2) u2(a, z);
endmodule
