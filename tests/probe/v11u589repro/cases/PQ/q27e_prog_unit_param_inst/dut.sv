localparam int L = 5;
program p (input logic [L-1:0] a);
endprogram
module top; logic [4:0] a; p u (.a(a)); endmodule
