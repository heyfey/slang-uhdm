
module c #(parameter P = 0) (); endmodule
module top; c #(.P(int'(-5))) u(); endmodule
