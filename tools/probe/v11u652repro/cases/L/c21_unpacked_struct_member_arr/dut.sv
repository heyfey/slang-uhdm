module dut (input logic clk, input logic [7:0] v, input logic [3:0] k, output logic [15:0] q);
  typedef struct { logic [15:0] d [2]; logic last; } beat_t;
  beat_t bb [2];
  always_ff @(posedge clk) bb[1].d[0][k*2 +: 8] <= v;
  assign q = bb[1].d[0];
endmodule
