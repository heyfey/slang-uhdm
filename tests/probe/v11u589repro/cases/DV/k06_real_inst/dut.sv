module m (input logic [1:0] a, real b);
endmodule
module top; logic [1:0] a; real b; m u (.a(a), .b(b)); endmodule
