module sub(output logic [31:0] n);
  parameter p = 16'h1234;
  assign n = $bits(p);
endmodule

module top(output logic [31:0] n1, output logic [31:0] n2);
  sub u1(.n(n1));
  sub #(.p(8'h12)) u2(.n(n2));
endmodule
