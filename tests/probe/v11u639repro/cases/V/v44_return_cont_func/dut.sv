typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
module dut (input logic [4:0] l, output pkt_s o);
  function automatic pkt_s mk(logic [4:0] x);
    pkt_s r;
    r = pkt_s'{len: x, default: '0};
    return r;
  endfunction
  assign o = mk(l);
endmodule
