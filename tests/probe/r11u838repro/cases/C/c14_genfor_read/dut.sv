module top(input enum logic [1:0] {A, B} p, output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = (p == B);
  end
endmodule
