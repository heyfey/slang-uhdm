module top(output logic [7:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    enum logic [1:0] {A = 2'd1, B = 2'd2} [3:0] v;
    assign v[0] = A;
  end
  assign o = g[0].v;
endmodule
