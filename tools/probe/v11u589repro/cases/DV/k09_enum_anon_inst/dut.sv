module m (input logic [1:0] a, enum logic [1:0] {A, B} b);
endmodule
module top; logic [1:0] a; m u (.a(a), .b());
endmodule
