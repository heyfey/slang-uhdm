module top(input logic [1:0] a, output logic y);
  if (1) begin : g
    bit m0 [4];
    bit signed [3:0] m1 [4];
    int unsigned m2 [4];
    byte unsigned m3 [2][2];
    logic [3:0] m4 [4];
    reg [3:0] m5 [4];
    assign y = m0[a];
  end
endmodule
