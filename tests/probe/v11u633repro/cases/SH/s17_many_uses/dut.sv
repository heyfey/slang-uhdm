interface intf;
  typedef struct packed { logic [3:0] a; logic b; } pkt_t;
  pkt_t d;
endinterface
module m(intf p, input logic [4:0] v, output logic [4:0] o, output logic [4:0] o2);
  typedef p.pkt_t pkt_t;
  localparam pkt_t P = '0;
  typedef struct packed { pkt_t h; logic z; } wrap_t;
  wrap_t w;
  wire pkt_t n;
  function automatic pkt_t f(pkt_t a);
    return a;
  endfunction
  assign n = p.d;
  assign w = {f(n), 1'b0};
  assign o = pkt_t'(v) ^ P;
  assign o2 = w.h;
endmodule
module top(input logic [4:0] v, output logic [4:0] o, o2);
  intf i();
  m u(.p(i), .v(v), .o(o), .o2(o2));
endmodule
