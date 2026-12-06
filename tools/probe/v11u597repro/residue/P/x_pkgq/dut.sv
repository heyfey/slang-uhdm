package p; typedef int pq_t[$]; endpackage
module dut(input int a, output int y);
  typedef int q_t[$];
  typedef int dyn_t[];
  typedef int as_t[string];
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 0) begin
      p::pq_t t;
      r = r - 1;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
