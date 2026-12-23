module top (input logic clk, output logic [4:0] q);
  typedef struct packed {
    logic       valid;
    logic [3:0] data;
  } pkt_s;
  pkt_s regs [3];
  localparam pkt_s IDLE = 5'h0A;
  always_ff @(posedge clk) regs <= '{default: IDLE};
  assign q = regs[2];
endmodule
