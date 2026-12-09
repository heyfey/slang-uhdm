typedef struct packed { logic a; logic [2:0] b; } S;
module top(input S [1:0][1:0] x, output logic o);
  assign o = x[0][0].a;
endmodule
