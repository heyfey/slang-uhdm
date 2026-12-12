package pk;
  typedef logic [5:0] six_t;
  localparam int W = 5;
endpackage
module top(input logic [7:0] a, input logic [3:0] b, output logic [7:0] o);
  localparam logic [7:0] LP = 8'h3;
  assign o = $bits(a) + $bits(8'h1);
endmodule
