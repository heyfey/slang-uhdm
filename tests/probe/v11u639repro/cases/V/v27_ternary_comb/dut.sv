typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
module dut (input logic s, output pkt_s o);
  always_comb o = s ? pkt_s'{hdr: 3'd1, default: '0} : pkt_s'{default: '1};
endmodule
