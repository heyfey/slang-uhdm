typedef struct packed {
  logic [1:0] hdr;
  logic [2:0] pay;
} pkt_s;
module leaf #(parameter type PT = pkt_s) (output logic [2:0] y);
  PT [1:0] q;
  assign q = '0;
  assign y = q[0].pay;
endmodule
module dut (output logic [2:0] y1, output logic [2:0] y2);
  leaf a (.y(y1));
  leaf b (.y(y2));
endmodule
