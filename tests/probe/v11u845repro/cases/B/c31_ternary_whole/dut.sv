module sub #(parameter p = 16'h1234) (output logic [31:0] n);
  assign n = 1 ? $bits(p) : 0;
endmodule

module top(output logic [31:0] n);
  sub u0(.n(n));
endmodule
