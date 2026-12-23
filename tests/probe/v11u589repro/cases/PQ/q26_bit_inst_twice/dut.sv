program p (input bit [3:0] a, output byte b);
endprogram
module top; bit [3:0] a1, a2; byte b1, b2; p u1 (.a(a1), .b(b1)); p u2 (.a(a2), .b(b2)); endmodule
