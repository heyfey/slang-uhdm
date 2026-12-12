module top (input logic [7:0] i, output logic [7:0] o);
  for (genvar k = 0; k < 2; k++) begin : g
    typedef logic [7:0] t_t;
    t_t v [2];
    assign v[0] = i;
    if (k == 0) begin : h
      assign o = v[0];
    end
  end
endmodule
