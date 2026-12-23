module top #(parameter int W = 8, parameter int D = 4)(input logic clk, input logic [1:0] a, output logic [7:0] y);
  if (1) begin : g
    bit [W-1:0] m0 [D-1:0];
    byte m1 [D];
    int m2 [0:D-1];
    integer m3 [D];
    shortint m4 [D];
    longint m5 [D];
    always @(posedge clk) m0[a] <= m1[a];
    assign y = m0[a];
  end
endmodule
