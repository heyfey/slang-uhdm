module top (input logic [7:0] i, output logic [7:0] o);
  if (1) begin : g
    typedef logic [7:0] t_t;
    always_comb begin
      t_t v;
      v = i;
      o = v;
    end
  end
endmodule
