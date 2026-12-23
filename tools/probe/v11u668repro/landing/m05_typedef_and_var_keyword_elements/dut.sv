typedef bit [7:0] b8_t;
module top(input logic [1:0] a, output logic y);
  if (1) begin : g
    b8_t m0 [4];
    var bit [3:0] m1 [4];
    bit [3:0][1:0] m2 [4];
    time m3 [2];
    assign y = m0[a][0];
  end
endmodule
