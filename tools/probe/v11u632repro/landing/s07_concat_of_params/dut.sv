module kid (input logic [7:0] x, input logic y, output logic z);
endmodule
module dut (input logic [3:0] a, input logic [3:0] b, input logic c, output logic [7:0] o, output logic p);
  localparam logic [3:0] A = 4'd3; localparam logic [3:0] B = 4'd9;
  kid  u ({A, B}, c, p);
endmodule
