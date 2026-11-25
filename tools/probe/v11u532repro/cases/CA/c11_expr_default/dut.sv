
module c #(parameter P = 2+2) (); endmodule
module top; c #(.P(int'(-5))) u(); endmodule
