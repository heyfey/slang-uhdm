module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  typedef logic [W-1:0] t_t;
  if (1) begin : g
    always_comb begin : p
      t_t r;
      r = i;
      o = r;
    end
  end
endmodule
