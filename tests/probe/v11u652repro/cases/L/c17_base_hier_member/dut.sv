module dut (input logic clk, input logic [7:0] v, input logic [3:0] k, output logic [16:0] q);
  typedef struct packed { logic [15:0] data; logic last; } beat_t;
  typedef struct packed { logic [3:0] f; } c_t;
  beat_t bb [2];
  c_t s;
  assign s.f = k;
  always_ff @(posedge clk) bb[1].data[s.f*2 +: 8] <= v;
  assign q = bb[1];
endmodule
