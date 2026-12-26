module top(output logic o);
  enum logic [1:0] {A, B} p;
  if (B == 1) begin : g
    assign o = p[0];
  end
endmodule
