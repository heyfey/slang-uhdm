module top;
  function automatic int f(int n);
    typedef int iq_t[$];
    iq_t q;
    q.push_back(n);
    return q.size();
  endfunction
  int r;
  initial r = f(3);
endmodule
