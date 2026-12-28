module sub #(parameter p = 16'h1234) (output logic [31:0] n);
  assign n[7:0] = $bits(p);
  assign n[31:8] = 0;
endmodule

module top(output logic [31:0] n);
  sub u0(.n(n));
endmodule
