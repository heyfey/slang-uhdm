module s (input a, output y); assign y = a; endmodule
module m (input a, output y);
s \u_s
(.a(a), .y(y));
endmodule
