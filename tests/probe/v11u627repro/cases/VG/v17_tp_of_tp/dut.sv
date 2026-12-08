typedef struct packed {
  logic [1:0] hdr;
  logic [2:0] pay;
} pkt_s;
module dut #(parameter type A = pkt_s, parameter type PT = A) (output logic [2:0] y);
  PT [1:0] bus;
  assign bus = '0;
  assign y = bus[0].pay;
endmodule
