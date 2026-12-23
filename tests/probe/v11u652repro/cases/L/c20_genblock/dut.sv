module dut (input logic clk, input logic [7:0] v, input logic [3:0] k, output logic [16:0] q);
  typedef struct packed { logic [15:0] data; logic last; } beat_t;
  if (1) begin : g
    beat_t bb [2];
    always_ff @(posedge clk) bb[1].data[k*2 +: 8] <= v;
    assign q = bb[1];
  end
endmodule
