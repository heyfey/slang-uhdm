package q;
  class c;
    int r;
    function void f(int n);
      typedef int iq_t[$];
      iq_t q;
      q.push_back(n);
      r = q.size();
    endfunction
  endclass
endpackage
module top;
  import q::*;
  c h;
  initial begin
    h = new;
    h.f(3);
  end
endmodule
