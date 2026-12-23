typedef struct packed {
  logic [1:0] hdr;
  logic [2:0] pay;
} pkt_s;
module dut #(parameter type PT = pkt_s) (output logic [2:0] y);
  PT [2:0] ba, bb;
  assign ba = '0;
  assign bb = ba;
  assign y = bb[1].pay;
endmodule
