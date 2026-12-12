module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o [3]);
  typedef logic [W-1:0] t_t;
  for (genvar k = 0; k < 3; k++) begin : g
    function automatic t_t f(t_t x);
      t_t r;
      r = x;
      return r;
    endfunction
    assign o[k] = f(i);
  end
endmodule
