module top (output logic [3:0] o);
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  localparam logic [1:0] D = 2'b10;
  s_t v;
  always_comb v = '{a: D, b: 2'b01};
  assign o = v;
endmodule
