module top(output logic [3:0] w);
  enum logic [1:0] { A, B } [1:0] e;
  initial begin
    e[0] = A;
    e[1] = B;
  end
  assign w = e;
endmodule
