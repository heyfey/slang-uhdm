module sub #(parameter int p = 5) (output logic [31:0] n);
  assign n = $bits(p);
endmodule

module top(output logic [31:0] n);
  logic [31:0] n2;
  sub u0(.n(n));
  sub #(.p(9)) u1(.n(n2));
endmodule
