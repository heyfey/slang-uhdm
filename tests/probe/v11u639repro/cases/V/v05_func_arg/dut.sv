typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
module dut (output logic [4:0] o);
  function automatic logic [4:0] getlen(pkt_s p);
    return p.len;
  endfunction
  always_comb o = getlen(pkt_s'{len: 5'd7, default: '0});
endmodule
