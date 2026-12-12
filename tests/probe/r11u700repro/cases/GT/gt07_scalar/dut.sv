module top (input logic [7:0] i, output logic [7:0] o);
  if (1) begin : g
    typedef logic t_t;
    t_t v;
    assign v = i[0];
    assign o[0] = v;
  end
endmodule
