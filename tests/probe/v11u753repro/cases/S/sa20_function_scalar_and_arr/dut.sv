module top;
  function automatic int f(int n);
    typedef int iq_t[$];
    typedef logic [3:0] v_t;
    iq_t q;
    v_t v;
    v = n;
    q.push_back(v);
    return q.size();
  endfunction
  int r;
  initial r = f(3);
endmodule
