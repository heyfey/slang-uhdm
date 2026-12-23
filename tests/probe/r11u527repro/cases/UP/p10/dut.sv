localparam K = 3;
module c(input b); endmodule
module top(input [7:0] o); c u(.b(o[K])); endmodule
