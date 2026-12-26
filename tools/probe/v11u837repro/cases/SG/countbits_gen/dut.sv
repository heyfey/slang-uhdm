module top(input logic [3:0] x, output logic [95:0] o, output logic [3:0] w);
  parameter P = 4'b1011;
  parameter real RP = 21.37;
  logic [7:0] arr [3:0];
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i*32 +: 32] = $countbits(4'b1011, 1'b1);
  end
  assign w = x;
endmodule
