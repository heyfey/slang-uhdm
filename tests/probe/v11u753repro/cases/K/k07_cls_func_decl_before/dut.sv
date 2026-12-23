package q;
  class c;
    function int f(int n);
      int s;
      typedef int iq_t[$];
      iq_t q;
      q.push_back(n);
      s = q.size();
      return s;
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
