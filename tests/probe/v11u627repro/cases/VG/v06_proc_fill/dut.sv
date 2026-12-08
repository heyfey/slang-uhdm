typedef struct packed {
  logic [1:0] hdr;
  logic [2:0] pay;
} pkt_s;
module dut #(parameter type PT = pkt_s) (output logic [2:0] y);
  PT [2:0] bus;
  always_comb bus = '1;
  assign y = bus[0].pay;
endmodule
