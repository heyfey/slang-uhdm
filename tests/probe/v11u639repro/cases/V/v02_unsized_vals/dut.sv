typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
module dut (output logic [8:0] o);
  always_comb o = pkt_s'{hdr: 1, len: '1, ok: 0};
endmodule
