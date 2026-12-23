package q;
  class c;
    extern function int f(int n);
  endclass
  function int c::f(int n);
    typedef int iq_t[$];
    iq_t q;
    q.push_back(n);
    return q.size();
  endfunction
endpackage
module top;
  import q::*;
  c h;
  int r;
  initial begin
    h = new;
    r = h.f(3);
  end
endmodule
