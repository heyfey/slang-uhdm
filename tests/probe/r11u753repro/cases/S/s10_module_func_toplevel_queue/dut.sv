module top ();
  function automatic int g();
    typedef int q_t[$];
    q_t q;
    q.push_back(2);
    return q.size();
  endfunction
endmodule
