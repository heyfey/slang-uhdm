module top(input enum logic [1:0] {A, B} p, output logic o);
  if (B == 1) begin : g
    assign o = p[0];
  end
endmodule
