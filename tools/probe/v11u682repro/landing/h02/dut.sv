package pk;
  typedef logic [5:0] six_t;
  localparam int W = 5;
endpackage
module top(input logic [7:0] a, input logic [3:0] b, output logic [7:0] o [14]);
  localparam logic [7:0] LP = 8'h3;
  assign o[0]  = $bits(logic [3:0]);
  assign o[1]  = $bits(int);
  assign o[2]  = $bits(pk::six_t);
  assign o[3]  = $bits(LP);
  assign o[4]  = $bits(pk::W);
  assign o[5]  = $bits({a, b});
  assign o[6]  = $bits(4'h1 + 4'h2);
  assign o[7]  = $bits("ab");
  assign o[8]  = $bits({4'h1, 2'b0});
  assign o[9]  = $bits('0);
  assign o[10] = $clog2(8);
  assign o[11] = $signed(4'h9);
  assign o[12] = $unsigned(-4'sd1);
  assign o[13] = $bits(a) + $bits(8'h1);
endmodule
