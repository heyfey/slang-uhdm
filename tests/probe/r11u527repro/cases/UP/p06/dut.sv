localparam K = 6;
module c(input b); endmodule
module mid(input [3:0] o); c u(.b((o != K))); endmodule
module top(input [3:0] o); mid m(.o(o)); endmodule
