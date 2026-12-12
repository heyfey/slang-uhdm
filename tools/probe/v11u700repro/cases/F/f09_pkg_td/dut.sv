package pk; typedef logic [7:0] t_t; endpackage
module top #(parameter int W = 8) (input logic [7:0] i, output logic [7:0] o);
  if (1) begin : g
    function automatic pk::t_t f(pk::t_t x);
      pk::t_t r;
      r = x;
      return r;
    endfunction
    assign o = f(i);
  end
endmodule
