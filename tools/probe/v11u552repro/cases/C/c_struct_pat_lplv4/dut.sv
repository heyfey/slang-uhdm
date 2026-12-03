typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
parameter s_t A = '{a: 4'h1, b: 4'h2};
module top(output logic o);
  localparam logic [3:0] M = A;
  assign o = 1'b0;
endmodule
