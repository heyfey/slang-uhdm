module sub #(parameter p = 16'h1) (output logic [31:0] n);
  assign n = $bits(p);
endmodule

module top(output logic [31:0] n);
  sub #(.p(5)) u0(.n(n));
endmodule
