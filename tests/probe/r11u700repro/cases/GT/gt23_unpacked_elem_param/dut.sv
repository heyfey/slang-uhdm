module top #(parameter int W = 8) (input logic [7:0] i, output logic [7:0] o);
  if (1) begin : g
    typedef logic [W-1:0] t_t;
    t_t v [2];
    assign v[0] = i;
    assign o = v[0];
  end
endmodule
