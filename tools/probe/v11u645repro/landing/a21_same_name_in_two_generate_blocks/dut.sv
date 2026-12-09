module top(output logic [3:0] o, output logic [3:0] q);
  if (1) begin : g0
    let A = 1;
    assign o = A;
  end
  if (1) begin : g1
    let A = 2;
    assign q = A;
  end
endmodule
