package pk;
  typedef int q_t[$];
endpackage
module top ();
  function automatic int g();
    typedef bit q_t[$];
    q_t q;
    return q.size();
  endfunction
endmodule
