interface ifc;
  typedef struct packed { logic [15:0] data; logic last; } beat_t;
  beat_t bb [2];
endinterface
module dut (input logic clk, input logic [7:0] v, input logic [3:0] k, output logic [16:0] q);
  ifc i();
  always_ff @(posedge clk) i.bb[1].data[k*2 +: 8] <= v;
  assign q = i.bb[1];
endmodule
