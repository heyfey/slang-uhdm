module top (input logic [7:0] i, output logic [7:0] o);
  if (1) begin : g
    typedef logic [7:0] t_t;
    t_t v = 8'd3;
    assign o = v ^ i;
  end
endmodule
