package q;
  class c;
    function int f();
      typedef int iq_t[$];
      iq_t q;
      q.push_back(1);
      return q.size();
    endfunction
  endclass
endpackage
module top;
  import q::*;
  c h;
  int r;
  initial begin
    h = new;
    r = h.f();
  end
endmodule
