package pk; localparam int L = 5; endpackage
module p (input logic [pk::L-1:0] a);
endmodule
module top; logic [4:0] a; p u (.a(a)); endmodule
