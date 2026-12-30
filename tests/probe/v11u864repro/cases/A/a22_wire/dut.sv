module M(input wire a, output wire b);
endmodule
module top;
  wire [1:0] a;
  wire [1:0] b;
  M m [1:0] (.*);
endmodule
