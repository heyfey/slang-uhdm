module dut(input int a, output int y);
  typedef int q_t[$];
  typedef int dyn_t[];
  typedef int as_t[string];
  function automatic int f(int x);
    int r;
    r = x;
    while (r > 0) begin
      dyn_t t, u;
      r = r - 1;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
