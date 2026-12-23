typedef struct packed {
  logic [1:0] hdr;
  logic [2:0] pay;
} pkt_s;
module dut #(parameter type PT = pkt_s) (input logic clk, input PT d, output logic [2:0] y);
  PT [1:0] bus;
  always_ff @(posedge clk) bus[0] <= d;
  assign y = bus[0].pay;
endmodule
