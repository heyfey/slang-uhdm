module dut (input logic clk, input logic [3:0] k, output logic [7:0] q);
  typedef struct packed { logic [15:0] data; logic last; } beat_t;
  beat_t bb [2];
  assign bb[0] = '0;
  assign bb[1] = '1;
  always_ff @(posedge clk) q <= bb[1].data[k*2 +: 8];
endmodule
