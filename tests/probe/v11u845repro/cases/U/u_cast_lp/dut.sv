module sub #(parameter A = 4) (output logic [31:0] n);
  localparam p = 8'(A);
  assign n = $bits(p);
endmodule

module top(output logic [31:0] n);
  sub u0(.n(n));
endmodule
