module c #(parameter int P = 0) (); if (P == 7) begin : t logic x; end endmodule
module top; c #(.P(W)) u(); endmodule
