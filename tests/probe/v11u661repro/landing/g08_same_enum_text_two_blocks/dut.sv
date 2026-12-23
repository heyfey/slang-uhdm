module top(input logic clk, input logic [3:0] d, output logic o);
  if (1) begin : a
    enum logic [1:0] {S0, S1} st;
    assign st = d[0] ? S1 : S0;
  end
  if (1) begin : b
    enum logic [1:0] {S0, S1} st;
    assign st = d[1] ? S1 : S0;
  end
  assign o = (a.st == b.st);
endmodule
