typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
module dut #(parameter logic [4:0] L = 5'd9) (output pkt_s o);
  always_comb o = pkt_s'{len: L, default: '0};
endmodule
