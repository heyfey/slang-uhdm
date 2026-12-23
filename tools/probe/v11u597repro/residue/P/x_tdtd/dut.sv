typedef int gq_t[$]; typedef gq_t qq_t;
module dut(input int a, output int y);
  typedef int q_t[$];
  typedef int dyn_t[];
  typedef int as_t[string];
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 0) begin
      qq_t t;
      r = r - 1;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
