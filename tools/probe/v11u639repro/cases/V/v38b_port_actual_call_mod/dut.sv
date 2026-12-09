typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
module sub (input pkt_s i, output logic [8:0] o);
  assign o = i;
endmodule
module dut (input logic [2:0] x, output logic [8:0] o);
  function automatic pkt_s fix(pkt_s p); return p; endfunction
  sub u(.i(fix(pkt_s'{hdr: x, default: '0})), .o(o));
endmodule
