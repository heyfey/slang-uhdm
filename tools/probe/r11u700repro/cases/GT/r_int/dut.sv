module top (input logic [7:0] i, output logic [7:0] o);
  if (1) begin : g
    typedef int t_t;
    t_t v;
    assign v = i;
    assign o = v;
  end
endmodule
