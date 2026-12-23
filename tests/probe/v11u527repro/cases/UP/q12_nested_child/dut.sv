localparam int K = 6;
module b(input logic [7:0] x); endmodule
module mid(input logic [7:0] y); b u(.x(y + K)); endmodule
module top; mid m(.y(8'd1)); endmodule
