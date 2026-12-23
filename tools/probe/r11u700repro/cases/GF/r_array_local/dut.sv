module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  typedef logic [W-1:0] t_t;
  if (1) begin : g
    function automatic t_t f(t_t x);
      t_t r [2];
      r[0] = x;
      return r[0];
    endfunction
    assign o = f(i);
  end
endmodule
