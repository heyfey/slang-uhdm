module top(input logic c, output logic [3:0] w);
  enum logic [1:0] { A, B } [1:0] e;
  always_comb begin
    e[0] = A;
    if (c) e[1] = B;
    else e[1] = A;
  end
  assign w = e;
endmodule
