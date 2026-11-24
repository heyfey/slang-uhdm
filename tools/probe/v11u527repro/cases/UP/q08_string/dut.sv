localparam string S = "ab";
module b(input logic [15:0] x); endmodule
module top; b u(.x(S)); endmodule
