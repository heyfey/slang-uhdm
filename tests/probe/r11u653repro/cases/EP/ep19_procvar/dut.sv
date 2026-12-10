module top(input logic c, output logic [3:0] w);
  always_comb begin
    enum logic [1:0] { A, B } [1:0] e;
    e[0] = A;
    e[1] = B;
    w = e;
  end
endmodule
