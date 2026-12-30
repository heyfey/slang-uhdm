module c #(parameter W = 8, parameter D = 2 * 8) (output [W-1:0] y); assign y = D; endmodule
module top (output [7:0] a, b); c #(.W(8), .D(16)) u0 (.y(a)); c #(.W(8), .D(2 * 8)) u1 (.y(b)); endmodule
