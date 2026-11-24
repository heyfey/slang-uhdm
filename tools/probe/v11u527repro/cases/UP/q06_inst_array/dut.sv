localparam int K = 1;
module b(input logic x); endmodule
module top; b u[1:0](.x(K == 1)); endmodule
