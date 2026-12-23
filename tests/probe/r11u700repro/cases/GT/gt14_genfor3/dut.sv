module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  for (genvar k = 0; k < 3; k++) begin : g
    localparam int N = W / 2;
    typedef logic [N-1:0] t_t;
    t_t v;
    assign v = i[N-1:0];
    assign o[k] = v[0];
  end
endmodule
