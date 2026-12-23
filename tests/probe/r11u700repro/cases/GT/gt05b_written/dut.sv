module top (input logic [7:0] i, output logic [7:0] o);
  if (1) begin : g
    typedef logic [3:0] t_t;
    t_t v;
    assign v = 4'd3;
  end
  assign o = i;
endmodule
