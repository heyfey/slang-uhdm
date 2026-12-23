module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  if (1) begin : g
    typedef logic [W-5:0] t_t;
    t_t v;
    assign v = i[3:0];
    assign o[3:0] = v;
  end
endmodule
