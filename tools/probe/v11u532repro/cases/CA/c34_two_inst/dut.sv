module c #(parameter P = 32'h0) (); logic [P[3:0]:0] v; endmodule
module top; c #(.P(32'(5))) u(); c #(.P(32'(~8'h0))) w(); endmodule
