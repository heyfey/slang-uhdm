localparam logic A = 1'b0;
module c #(parameter P = 4'h0) (); endmodule
module top; c #(.P(4'(~A))) u(); endmodule
