package p;
  typedef struct packed { logic [1:0] sel; logic [2:0] addr; } pa_t;
endpackage
module m import p::*; (output logic [1:0] q);
  if (1) begin : g
    pa_t v;
    assign v = '0;
  end
  assign q = 2'b0;
endmodule
module top(output logic [1:0] q);
  m u(.q(q));
endmodule
