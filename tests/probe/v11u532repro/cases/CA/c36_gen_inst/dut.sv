module c #(parameter P = 32'h0) (); endmodule
module top; for (genvar i = 0; i < 2; i++) begin : g c #(.P(32'(i + 1))) u(); end endmodule
