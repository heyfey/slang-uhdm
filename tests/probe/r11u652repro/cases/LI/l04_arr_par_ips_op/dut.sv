module dut (input logic clk, input logic [7:0] v, output logic [23:0] q);
  typedef struct packed { logic [15:0] data; logic last; } beat_t;
  localparam int P = 1;
  beat_t bb [2];
  beat_t s;
  always_ff @(posedge clk) begin
    bb[P].data[2*4 +: 8] <= v;
  end
  assign q = {bb[1].data, s.data[7:0]};
endmodule
