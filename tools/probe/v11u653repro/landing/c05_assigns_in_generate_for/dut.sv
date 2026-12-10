module top(output logic [7:0] o);
  enum logic [1:0] {A = 2'd1, B = 2'd2} [3:0] v;
  for (genvar i = 0; i < 3; i++) begin : g
    assign v[i] = A;
  end
  assign o = v;
endmodule
