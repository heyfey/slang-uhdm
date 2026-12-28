module sub(output logic [31:0] n);
  parameter [15:0] p = 16'h1234;
  assign n = $bits(p);
endmodule

module top(output logic [31:0] n);
  sub #(.p(8'h12)) u(.n(n));
endmodule
