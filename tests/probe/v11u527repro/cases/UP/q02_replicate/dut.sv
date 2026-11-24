localparam int K = 3;
module b(input logic [2:0] x); endmodule
module top; b u(.x({K{1'b1}})); endmodule
