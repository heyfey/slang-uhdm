module top(input logic [3:0] c, input logic [1:0] k, input logic [2:0] i, output logic [3:0] o);
  localparam logic [3:0] L = {2{4'b0110}}[5:2];
  assign o = L;
endmodule
