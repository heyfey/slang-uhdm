typedef struct packed {
  logic [1:0] hdr;
  logic [2:0] pay;
} pkt_s;
module dut (output logic [2:0] y);
  localparam type PT = pkt_s;
  PT [1:0] bus;
  assign bus = '1;
  assign y = bus[0].pay;
endmodule
