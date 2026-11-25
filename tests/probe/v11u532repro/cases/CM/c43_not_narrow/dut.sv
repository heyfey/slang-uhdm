localparam logic [7:0] A = 8'h01;
module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(4'(~A))) u(); endmodule
