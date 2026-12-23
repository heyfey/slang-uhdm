localparam logic [7:0] K = 8'hA5;
module b(input logic [7:0] x); endmodule
module top; logic [7:0] q; b u(.x(q ^ K)); endmodule
