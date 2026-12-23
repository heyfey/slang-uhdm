package q;
  class c;
    function int f(int n);
      typedef int iq_t[2];
      iq_t q;
      q[0] = n;
      return q[0];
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
