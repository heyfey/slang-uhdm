localparam logic [7:0] A = 8'h81;
module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(32'(A << 2) + 32'(A >> 1))) u(); endmodule
