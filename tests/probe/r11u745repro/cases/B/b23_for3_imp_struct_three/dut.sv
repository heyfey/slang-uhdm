package p;
  typedef struct packed { logic [1:0] sel; logic [2:0] addr; } pa_t;
endpackage
module m import p::*; (output logic [1:0] q);
  for (genvar k = 0; k < 3; k++) begin : g
    localparam pa_t C = '{sel: 2'd1, addr: 3'd2};
  end
  assign q = 2'b0;
endmodule
module top(output logic [5:0] q);
  m u0(.q(q[1:0]));
  m u1(.q(q[3:2]));
  m u2(.q(q[5:4]));
endmodule
