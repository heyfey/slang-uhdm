module sub #(parameter int p = 5) (output logic [31:0] n);
  assign n = $bits(p);
endmodule

module top(output logic [31:0] n);
  sub #(.p(7)) u0(.n(n));
endmodule
