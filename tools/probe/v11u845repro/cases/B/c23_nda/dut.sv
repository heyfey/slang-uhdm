module sub #(parameter p = 16'h1234) (output logic [31:0] n);
  wire [31:0] w = $bits(p);
  assign n = w;
endmodule

module top(output logic [31:0] n);
  sub u0(.n(n));
endmodule
