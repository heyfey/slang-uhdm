module top;
  function automatic int f(int n);
    typedef int q_t[$];
    q_t q;
    q = q_t'({n, n});
    return q.size();
  endfunction
  int r;
  initial r = f(3);
endmodule
