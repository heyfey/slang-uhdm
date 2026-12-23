typedef struct packed {
  logic [1:0] hdr;
  logic [2:0] pay;
} pkt_s;
module dut #(parameter type PT = pkt_s) (inout PT [1:0] io, output logic [2:0] y);
  assign y = io[0].pay;
endmodule
