package q;
  function automatic int f(int n);
    typedef int iq_t[$];
    typedef int jq_t[$];
    iq_t q;
    jq_t b;
    q.push_back(n);
    b.push_back(n);
    return q.size() + b.size();
  endfunction
endpackage
module top;
  import q::*;
  int r;
  initial begin
    r = f(3);
  end
endmodule
