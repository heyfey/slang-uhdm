module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  typedef logic [W-1:0] t_t;
  if (1) begin : g
    function automatic t_t f(t_t x);
      logic [W-1:0] r;
      r = x;
      return r;
    endfunction
    assign o = f(i);
  end
endmodule
