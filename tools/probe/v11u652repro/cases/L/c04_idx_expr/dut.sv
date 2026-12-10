module dut (input logic clk, input logic [1:0] i, input logic [7:0] v, input logic [3:0] k, output logic [16:0] q);
  typedef struct packed { logic [15:0] data; logic last; } beat_t;
  beat_t bb [4];
  always_ff @(posedge clk) bb[i+1].data[k*2 +: 8] <= v;
  assign q = bb[1];
endmodule
