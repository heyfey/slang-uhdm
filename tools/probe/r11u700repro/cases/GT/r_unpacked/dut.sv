module top (input logic [7:0] i, output logic [7:0] o);
  if (1) begin : g
    typedef logic [3:0] t_t [2];
    t_t v;
    assign v[0] = i[3:0];
    assign o[3:0] = v[0];
  end
endmodule
