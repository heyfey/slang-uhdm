package p;
  typedef logic [3:0] nib_t;
  parameter nib_t [3:0] T = {4'h1, 4'h2, 4'h3, 4'h4};
endpackage
module top(output logic [3:0] a);
  assign a = p::T[1];
endmodule
