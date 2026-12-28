module sub #(parameter A = 4, parameter p = 2.0 * 1.5) (output logic [31:0] n);
  assign n = $bits(p);
endmodule

module top(output logic [31:0] n);
  sub u0(.n(n));
endmodule
