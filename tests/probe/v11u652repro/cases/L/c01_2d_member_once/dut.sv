module dut (input logic clk, input logic [15:0] v, input logic [1:0] k, output logic [32:0] q);
  typedef struct packed { logic [3:0][7:0] data; logic last; } beat_t;
  beat_t bb [2];
  always_ff @(posedge clk) bb[1].data[k*2 +: 2] <= v;
  assign q = bb[1];
endmodule
