module s (input a, output y); assign y = a; endmodule
module m (input a, output y);
wire \x_y ;
assign \x_y = a;
s u (.a(\x_y
), .y(y));
endmodule
