module dut (input logic clk, input logic [7:0] v, output logic [16:0] q);
  typedef struct packed { logic [15:0] data; logic last; } beat_t;
  beat_t bb [2];
  always_ff @(posedge clk)
    for (int j = 0; j < 2; j++) bb[1].data[j*8 +: 8] <= v;
  assign q = bb[1];
endmodule
