interface intf;
  typedef struct packed { logic [3:0] a; logic b; } pkt_t;
  pkt_t d;
endinterface
module m(intf p, input logic [3:0] s, output logic [4:0] o);
  typedef p.pkt_t pkt_t;
  function automatic pkt_t f(input logic [3:0] q);
    pkt_t v;
    v.a = q;
    v.b = 1'b1;
    return v;
  endfunction
  assign o = f(s);
endmodule
module top(input logic [3:0] s, output logic [4:0] o);
  intf i();
  m u(.p(i), .s(s), .o(o));
endmodule
