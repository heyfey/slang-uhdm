module ch(input logic [3:0] x, output logic [31:0] o);
  parameter P = 4'b1011;
  parameter real RP = 21.37;
  logic [7:0] arr [3:0];
  assign o = $signed($countones(4'b1011));
endmodule
module top(input logic [3:0] x, output logic [31:0] o1, output logic [31:0] o2);
  ch a(.x(x), .o(o1));
  ch b(.x(x), .o(o2));
endmodule
