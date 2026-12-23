package q;
  class c;
    function int f(int n);
      typedef int iq_t[$];
      return n;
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
