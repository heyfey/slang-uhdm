localparam logic signed [7:0] A = -8'sd3;
module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(int'(A))) u(); endmodule
