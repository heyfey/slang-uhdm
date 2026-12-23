module top (input logic [7:0] i, output logic [7:0] o);
  if (1) begin : g
    typedef logic [3:0] t_t;
    typedef t_t u_t;
    u_t v;
    assign v = i[3:0];
    assign o[3:0] = v;
  end
endmodule
