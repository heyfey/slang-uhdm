module top(input logic clk, input logic [3:0] d, output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    enum logic [2:0] {A = 'd1, B = 'd2, C = 3'd4} st;
    assign st = d[i] ? C : A;
    assign o[i] = (st != A);
  end
endmodule
