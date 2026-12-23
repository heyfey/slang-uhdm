package q;
  function automatic int f(int n);
    typedef int iq_t[$];
    iq_t q;
    q.push_back(n);
    return q.size();
  endfunction
endpackage
module top;
  import q::*;
  int r;
  initial begin
    r = f(3);
  end
endmodule
