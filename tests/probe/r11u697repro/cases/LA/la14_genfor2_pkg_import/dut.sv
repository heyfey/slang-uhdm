package p;
  typedef struct packed { logic a; logic [2:0] b; } s_t;
endpackage
module top import p::*; (input logic [3:0] x, output logic [3:0] y [2]);
  for (genvar g = 0; g < 2; g++) begin : gg
    s_t arr [2];
    assign arr = '{s_t'(x), s_t'(~x)};
    assign y[g] = arr[g];
  end
endmodule
