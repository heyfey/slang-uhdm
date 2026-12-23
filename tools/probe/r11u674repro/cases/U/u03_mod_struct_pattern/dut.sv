typedef struct packed { logic a; logic [2:0] b; } s_t;
module top (input logic [3:0] x, output logic [3:0] y [2]);
  s_t arr [2];
  assign arr = '{s_t'(x), s_t'(~x)};
  assign y[0] = arr[0];
  assign y[1] = arr[1];
endmodule
