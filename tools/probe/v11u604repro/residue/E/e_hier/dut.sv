module s (input a, output y); wire \x_y ; assign \x_y = a; assign y = a; endmodule
module m (input a, output y, output z);
s u (.a(a), .y(y));
assign z = u.\x_y
;
endmodule
