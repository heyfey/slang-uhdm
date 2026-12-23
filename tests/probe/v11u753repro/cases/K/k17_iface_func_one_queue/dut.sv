interface ifc;
  function automatic int f(int n);
    typedef int iq_t[$];
    iq_t q;
    q.push_back(n);
    return q.size();
  endfunction
endinterface
module top;
  ifc i();
  int r;
  initial r = i.f(3);
endmodule
