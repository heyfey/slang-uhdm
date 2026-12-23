localparam int K = 6;
module b(input logic [7:0] x); endmodule
module top; logic s; b u(.x(s ? K : 8'd0)); endmodule
