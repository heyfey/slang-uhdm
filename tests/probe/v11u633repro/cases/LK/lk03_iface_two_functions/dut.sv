interface intf;
  typedef struct packed { logic [3:0] a; logic b; } pkt_t;
  pkt_t d;
endinterface
module m(intf p, input logic [3:0] s, output logic [4:0] o, o2);
  typedef p.pkt_t pkt_t;
  function automatic pkt_t f();
    pkt_t v;
    v.a = s;
    v.b = 1'b0;
    return v;
  endfunction
  function automatic pkt_t g();
    pkt_t w;
    w.b = 1'b1;
    w.a = 4'h3;
    return w;
  endfunction
  assign o = f();
  assign o2 = g();
endmodule
module top(input logic [3:0] s, output logic [4:0] o, o2);
  intf i();
  m u(.p(i), .s(s), .o(o), .o2(o2));
endmodule
