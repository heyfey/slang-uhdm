module sub #(parameter [11:0] p = 0) (output logic [31:0] n);
  assign n = $bits(p);
endmodule

module top(output logic [31:0] n);
  sub #(.p(4'h3)) u0(.n(n));
endmodule
