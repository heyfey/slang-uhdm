localparam int K = 6;
module b(input logic x); endmodule
module top; b u(.x(K[1])); endmodule
