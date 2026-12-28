module sub #(parameter real p = 1.5) (output logic [31:0] n);
  assign n = $bits(p);
endmodule

module top(output logic [31:0] n);
  sub #(.p(2.5)) u0(.n(n));
endmodule
