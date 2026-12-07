module m0 #(parameter A = 4) (); localparam B = 1; endmodule
module m1 #(parameter A = 4) (); m0 #(.A(A)) c(); endmodule
module m2 #(parameter A = 4) (); m1 #(.A(A)) c(); endmodule
module m3 #(parameter A = 4) (); m2 #(.A(A)) c(); endmodule
module m4 #(parameter A = 4) (); m3 #(.A(A)) c(); endmodule
module m5 #(parameter A = 4) (); m4 #(.A(A)) c(); endmodule
module m6 #(parameter A = 4) (); m5 #(.A(A)) c(); endmodule
module m7 #(parameter A = 4) (); m6 #(.A(A)) c(); endmodule
module m8 #(parameter A = 4) (); m7 #(.A(A)) c(); endmodule
module m9 #(parameter A = 4) (); m8 #(.A(A)) c(); endmodule
module m10 #(parameter A = 4) (); m9 #(.A(A)) c(); endmodule
module top; m10 #(.A('d5)) u(); endmodule
