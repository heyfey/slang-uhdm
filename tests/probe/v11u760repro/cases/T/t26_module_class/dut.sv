module top;
  class c;
    typedef logic [7:0] t_t;
    t_t a;
  endclass
  c h;
  for (genvar i = 0; i < 3; i++) begin : g
    logic [7:0] q;
  end
endmodule
