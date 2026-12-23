package q;
  typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
endpackage
module dut (output logic [8:0] o);
  import q::*;
  assign o = pkt_s'{ok: 1'b1, default: '0};
endmodule
