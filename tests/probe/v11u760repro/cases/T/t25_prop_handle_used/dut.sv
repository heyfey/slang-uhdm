package pk;
  class c;
    typedef logic [7:0] t_t;
    t_t a;
    function void set();
      a = 3;
    endfunction
  endclass
endpackage
module top;
  import pk::*;
  c h;
  initial begin
    h = new;
    h.set();
  end
endmodule
