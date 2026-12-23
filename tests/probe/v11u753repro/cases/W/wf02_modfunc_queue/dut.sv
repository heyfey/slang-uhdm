module top;
  function automatic int f();
    typedef int q_t[$];
    q_t q;
    int r;
    foreach (q[i]) r += q[i];
    return r;
  endfunction
endmodule
