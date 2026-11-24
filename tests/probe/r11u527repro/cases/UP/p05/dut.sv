module c(input b); endmodule
module top #(parameter K = 6) (input [3:0] o); c u(.b((o != K))); endmodule
