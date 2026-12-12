module top (input logic [7:0] i, output logic [7:0] o);
  if (1) begin : g
    typedef logic [3:0] t_t;
    t_t [1:0] v;
    assign v = i;
    assign o = v;
  end
endmodule
