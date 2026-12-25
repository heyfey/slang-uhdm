// variables with a literal initializer of another width or base than the
// variable's type, variables that are never written and are read, and the
// controls: a variable that is written, an initializer of the same width
module top(input logic clk, output logic [7:0] a, output logic [15:0] b, output integer c,
           output logic [3:0] d, output int e);
  logic [7:0] narrow_init = 4'hF;
  logic [3:0] wide_init = 8'hA5;
  logic [7:0] same_init = 8'h3C;
  logic signed [7:0] sg_init = 4'sb1010;
  integer never_i;
  integer init_i = 'd9;
  int never_n;
  int written = 5;
  bit [5:0] dec_init = 3;
  logic [11:0] oct_init = 6'o17;
  logic unb_init = '1;
  logic [7:0] unb_vec = '1;
  always_ff @(posedge clk) written <= written + 1;
  assign a = narrow_init + same_init;
  assign b = wide_init + sg_init + oct_init + unb_vec;
  assign c = never_i;
  assign d = never_i;
  assign e = never_n + init_i + written + dec_init + unb_init;
endmodule
