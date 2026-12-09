typedef struct packed { logic a; logic [2:0] b; } S;
module top #(parameter int N = 2)(input S [N-1:0] x, output logic o);
  assign o = x[0].a;
endmodule
