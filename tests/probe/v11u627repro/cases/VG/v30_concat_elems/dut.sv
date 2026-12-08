typedef struct packed {
  logic [1:0] hdr;
  logic [2:0] pay;
} pkt_s;
module dut #(parameter type PT = pkt_s) (input logic [4:0] d, output logic [2:0] y);
  PT [2:0] bus;
  assign bus = {3{d}};
  assign y = bus[2].pay;
endmodule
