`define PRE(n) sig_``n
`define MID(a, n) a``n``_q
`define IDX(Q, I) Q``[I]
`define TWO(Q, I, J) `IDX(Q, I) ^ `IDX(Q, J)
`define ARR(Q, I) Q``_arr[I].f
module leaf(input logic [3:0] d, input logic [1:0] i, output logic [3:0] y);
  logic sig_a;
  logic bus0_q;
  typedef struct packed { logic f; logic g; } e_t;
  e_t [3:0] d_arr;
  assign d_arr = {4{2'b10}};
  assign `PRE(a) = d[0];
  assign `MID(bus, 0) = `IDX(d, i);
  assign y[0] = `TWO(d, i, 2'd3);
  assign y[1] = `ARR(d, i);
  assign y[2] = `IDX(d, i + 2'd1) & `PRE(a);
  assign y[3] = bus0_q;
endmodule
module top(input logic [3:0] d, input logic [1:0] i, output logic [3:0] y0, output logic [3:0] y1);
  leaf u0(.d(d), .i(i), .y(y0));
  for (genvar k = 0; k < 1; k++) begin : g
    leaf u1(.d(d), .i(i), .y(y1));
  end
endmodule
