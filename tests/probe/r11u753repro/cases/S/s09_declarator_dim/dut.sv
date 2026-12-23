module top ();
  function automatic int g();
    typedef int q_t[$];
    q_t q [2];
    return q[0].size();
  endfunction
endmodule
