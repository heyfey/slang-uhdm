module sub #(parameter D = 8) (input logic [7:0] a, output logic [7:0] y);
  localparam logic [$clog2(D)-1:0] W = '1;
  localparam logic [$clog2(D):-1] X = '0;
  assign y = a + W + X;
endmodule
module top(input logic [7:0] a, output logic [7:0] y, z);
  sub #(.D(4)) u1(.a(a), .y(y));
  sub #(.D(16)) u2(.a(a), .y(z));
endmodule
