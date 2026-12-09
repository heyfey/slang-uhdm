typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
class C;
  pkt_s p;
  function void set();
    p = pkt_s'{hdr: 3'd2, default: '0};
  endfunction
endclass
module dut (output logic [8:0] o);
  C c;
  initial begin c = new; c.set(); o = c.p; end
endmodule
