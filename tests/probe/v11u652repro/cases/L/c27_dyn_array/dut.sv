module dut (input logic clk, input logic [7:0] v, input logic [3:0] k, output logic [16:0] q);
  typedef struct packed { logic [15:0] data; logic last; } beat_t;
  beat_t bb [];
  initial bb = new[2];
  always @(posedge clk) bb[1].data[k*2 +: 8] = v;
  assign q = '0;
endmodule
