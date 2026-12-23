module top (input logic [7:0] i, output logic [7:0] o);
  if (1) begin : g
    typedef logic [3:0] t_t;
  end
  assign o = i;
endmodule
