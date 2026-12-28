module top(output logic [31:0] n);
  parameter p = 16'h1234;
  always_comb n = $bits(p);
endmodule
