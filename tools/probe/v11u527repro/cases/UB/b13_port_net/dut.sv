parameter int unsigned Z = 2;
module c(input logic [7:Z] p, output logic [7:Z] q);
  assign q = p;
endmodule
module top; logic [7:2] a, b; c u(.p(a), .q(b)); endmodule
