module top (input logic [7:0] i, output logic [7:0] o);
  for (genvar k = 0; k < 3; k++) begin : g
    typedef logic [k:0] t_t;
    t_t v;
    assign v = i[k:0];
    assign o[k] = v[0];
  end
endmodule
