typedef struct packed {
  logic [1:0] hdr;
  logic [2:0] pay;
} pkt_s;
module dut (y, bus);
  parameter type PT = pkt_s;
  output logic [2:0] y;
  output PT [1:0] bus;
  assign bus = '0;
  assign y = bus[0].pay;
endmodule
