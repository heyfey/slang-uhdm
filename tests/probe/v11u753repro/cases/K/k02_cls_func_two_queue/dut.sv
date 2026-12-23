package q;
  class c;
    function int f(int n);
      typedef int iq_t[$];
      typedef int jq_t[$];
      iq_t q;
      jq_t b;
      q.push_back(n);
      b.push_back(n);
      return q.size() + b.size();
    endfunction
  endclass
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
