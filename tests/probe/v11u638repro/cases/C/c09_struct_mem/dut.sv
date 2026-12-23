localparam int W = 4;
typedef struct packed { logic [W-1:0] a; } S;
module top(input S [1:0] x, output logic o);
  assign o = x[0].a[0];
endmodule
