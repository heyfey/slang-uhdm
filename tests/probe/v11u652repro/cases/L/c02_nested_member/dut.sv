module dut (input logic clk, input logic [7:0] v, input logic [3:0] k, output logic [16:0] q);
  typedef struct packed { logic [15:0] m; } in_t;
  typedef struct packed { in_t s; logic last; } beat_t;
  beat_t bb [2];
  always_ff @(posedge clk) bb[1].s.m[k*2 +: 8] <= v;
  assign q = bb[1];
endmodule
