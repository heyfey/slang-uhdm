localparam int K = 3;
localparam int K2 = K + 1;
module b(input logic [7:0] x); endmodule
module top; b u(.x(K2 + 1)); endmodule
