typedef logic [7:0] t8;
module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(t8'(5))) u(); endmodule
