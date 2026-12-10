module dut (input logic clk, input logic [7:0] v, input logic [3:0] k, output logic [23:0] q, output logic [7:0] r);
  typedef struct packed { logic [15:0] data; logic last; } beat_t;
  beat_t bb [2];
  beat_t s;
  task automatic t(input logic [3:0] kk); bb[1].data[kk*2 +: 8] = v; endtask
  always_comb t(k);
  assign q = {bb[1].data, s.data[7:0]};
endmodule
