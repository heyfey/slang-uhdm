localparam K = 6;
module c(input [3:0] b); endmodule
module top(input [3:0] o); c u(.b(o + K)); endmodule
