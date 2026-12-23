module c #(parameter int P = 1); logic [P-1:0] s; endmodule
module top; localparam int L = W; c #(.P(L)) u(); endmodule
