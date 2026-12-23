package p;
  typedef enum logic [1:0] {A, B, C} e_t;
endpackage
module m import p::*; (output logic [1:0] q);
  if (1) begin : g
    localparam e_t E = B;
  end
  assign q = 2'b0;
endmodule
module top(output logic [1:0] q);
  m u(.q(q));
endmodule
