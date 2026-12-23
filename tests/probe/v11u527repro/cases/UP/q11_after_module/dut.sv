module b(input logic [7:0] x); endmodule
module top; logic [7:0] q; b u(.x(q & K)); endmodule
localparam int K = 7;
