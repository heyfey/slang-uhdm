typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
module dut (output logic [12:0] o);
  always_comb o = {pkt_s'{hdr: 3'd1, default: '0}, 4'hA};
endmodule
