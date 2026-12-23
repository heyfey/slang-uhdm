module top(output logic [3:0] w);
  if (1) begin : g
    enum logic [1:0] { A, B } [1:0] e;
    assign e[0] = A;
    assign w = e;
  end
endmodule
