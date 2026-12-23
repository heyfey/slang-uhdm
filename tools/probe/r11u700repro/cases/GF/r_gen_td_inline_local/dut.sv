module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  if (1) begin : g
    typedef logic [W-1:0] t_t;
    function automatic t_t f(t_t x);
      logic [W-1:0] r;
      r = x;
      return r;
    endfunction
    assign o = f(i);
  end
endmodule
