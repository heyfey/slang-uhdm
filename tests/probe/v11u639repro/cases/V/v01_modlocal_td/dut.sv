module dut (output logic [8:0] o);
  typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
  always_comb o = pkt_s'{hdr: 3'd1, len: 5'd2, ok: 1'b1};
endmodule
