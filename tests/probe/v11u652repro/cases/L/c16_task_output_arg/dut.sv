module dut (input logic clk, input logic [3:0] k, output logic [16:0] q);
  typedef struct packed { logic [15:0] data; logic last; } beat_t;
  beat_t bb [2];
  task automatic t(output logic [7:0] o); o = 8'h5; endtask
  always_ff @(posedge clk) t(bb[1].data[k*2 +: 8]);
  assign q = bb[1];
endmodule
