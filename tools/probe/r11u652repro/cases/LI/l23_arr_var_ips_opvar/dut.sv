module dut (input logic clk, input logic [7:0] v, input logic [3:0] k, output logic [23:0] q);
  typedef struct packed { logic [15:0] data; logic last; } beat_t;
  localparam int P = 1;
  localparam int W = 8;
  beat_t bb [2];
  beat_t s;
  always_ff @(posedge clk) begin
    bb[k[0]].data[k*2 +: 8] <= v;
  end
  assign q = {bb[1].data, s.data[7:0]};
endmodule
