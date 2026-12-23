// unsized 'sh into narrower and equal-width targets, and procedural
module top(output [31:0] a, output [15:0] b, output logic [39:0] c);
  assign a = 'sh80000000;
  assign b = 'sh8000;
  always_comb c = 'sh80000000;
endmodule
