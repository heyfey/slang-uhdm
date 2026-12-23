module top (input logic [7:0] i, output logic [7:0] o);
  if (1) begin : g
    if (1) begin : h
      typedef logic [7:0] t_t;
      t_t v;
      assign v = i;
      assign o = v;
    end
  end
endmodule
