module dut (input logic clk, input logic [7:0] v, output logic [23:0] q);
  typedef struct packed { logic [15:0] data; logic last; } beat_t;
  localparam int P = 1;
  localparam int L = 8;
  beat_t bb [2];
  always_ff @(posedge clk) begin
    for (int i = 0; i < 2; i++)
      for (int k = 0; k < 2; k++)
        bb[i].data[k*8 +: 8] <= v;
  end
  assign q = {bb[1].data, bb[0].data[7:0]};
endmodule
