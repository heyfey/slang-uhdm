typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
module dut (input logic [1023:0] w, output logic [1:0] o);
  always_comb o = w[pkt_s'{hdr: 3'd1, default: '0} +: 2];
endmodule
