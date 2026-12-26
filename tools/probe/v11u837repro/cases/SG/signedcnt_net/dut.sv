module top(input logic [3:0] x, output logic [31:0] o, output logic [3:0] w);
  parameter P = 4'b1011;
  parameter real RP = 21.37;
  logic [7:0] arr [3:0];
  wire [31:0] n = $signed($countones(4'b1011));
  assign o = n;
  assign w = x;
endmodule
