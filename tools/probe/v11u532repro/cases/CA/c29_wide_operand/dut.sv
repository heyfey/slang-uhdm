localparam logic [79:0] W = 80'h1;
module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(32'(~W))) u(); endmodule
