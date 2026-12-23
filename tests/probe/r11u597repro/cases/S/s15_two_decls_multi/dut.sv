module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 0) begin
      int t, u;
      logic [3:0] v;
      t = r - 1;
      u = t;
      v = u[3:0];
      r = u;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
