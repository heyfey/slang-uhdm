typedef struct packed {
  logic [1:0] hdr;
  logic [2:0] pay;
} pkt_s;
module dut #(parameter type PT = pkt_s) (output logic [2:0] y);
  PT [1:0][2:0] bus;
  assign bus = '1;
  assign y = bus[1][2].pay;
endmodule
