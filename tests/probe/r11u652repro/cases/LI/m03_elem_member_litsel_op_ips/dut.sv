module dut (input logic clk, input logic [7:0] v, input logic [3:0] k, input logic j, output logic [31:0] q);
  typedef struct packed { logic [1:0][15:0] data; logic last; } beat_t;
  beat_t bb [2];
  always_ff @(posedge clk) bb[1].data[1][k*2 +: 8] <= v;
  assign q = bb[1].data;
endmodule
