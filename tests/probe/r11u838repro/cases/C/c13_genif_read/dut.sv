module top(input enum logic [1:0] {A, B} p, output logic o);
  if (1) begin : g
    assign o = (p == A);
  end
endmodule
