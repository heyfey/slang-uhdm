package pk; localparam int L = 5; endpackage
program p (input logic [pk::L-1:0] a);
endprogram
module top; logic [4:0] a; p u (.a(a)); endmodule
