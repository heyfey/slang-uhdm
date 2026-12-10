module dut (input logic clk, input logic [7:0] v, input logic [3:0] k, output logic [33:0] q);
  typedef struct packed { logic [15:0] data; logic last; } beat_t;
  beat_t [1:0] bb;
  always_ff @(posedge clk) bb[1].data[k*2 +: 8] <= v;
  assign q = bb;
endmodule
