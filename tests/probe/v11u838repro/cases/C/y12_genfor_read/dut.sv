module top(input enum logic [1:0] {A, B} p, output logic o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = (p == B);
  end
endmodule
