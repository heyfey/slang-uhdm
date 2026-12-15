package pk;
  typedef logic [7:0] byte_t;
  class box #(int N = 1);
    byte_t v;
    byte_t w;
    function void f();
      v = N;
      w = v;
    endfunction
  endclass
endpackage
module top;
  import pk::*;
  box #(2) b2;
  box #(3) b3;
  initial begin
    b2 = new; b3 = new;
    b2.f(); b3.f();
  end
endmodule
