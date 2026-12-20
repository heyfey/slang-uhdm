package pk;
  class c;
    typedef logic [7:0] t_t;
    t_t a;
  endclass
endpackage
module sub;
  import pk::*;
  c h;
endmodule
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    sub s();
  end
endmodule
