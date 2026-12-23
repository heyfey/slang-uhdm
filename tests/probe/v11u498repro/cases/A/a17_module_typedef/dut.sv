module top(output logic [5:0] y);
  typedef struct packed { logic [5:0] m0; logic [1:0] m1; } loc_t;
  localparam loc_t LQ = '{m0: 6'd33, m1: 2'd2};
  assign y = LQ.m0;
endmodule
