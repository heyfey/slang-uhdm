module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  if (1) begin : g
    localparam int N = W / 2;
    typedef logic [N-1:0] t_t;
    t_t v;
    assign v = i[N-1:0];
    assign o[N-1:0] = v;
  end
endmodule
