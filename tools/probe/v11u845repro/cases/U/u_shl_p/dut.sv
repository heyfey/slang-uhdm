module sub #(parameter A = 4, parameter p = 1 << A) (output logic [31:0] n);
  assign n = $bits(p);
endmodule

module top(output logic [31:0] n);
  sub u0(.n(n));
endmodule
