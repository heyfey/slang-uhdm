module top (input logic [3:0] d, output logic [3:0] q);
  typedef struct {
    struct { logic [3:0] a; logic c; } slot[2];
    logic v;
  } pkt_t;
  function automatic pkt_t mk(input logic [3:0] x);
    pkt_t r;
    r.slot[0].a = x;
    r.slot[1].a = ~x;
    r.slot[0].c = 1'b0;
    r.slot[1].c = 1'b1;
    r.v = 1'b1;
    return r;
  endfunction
  pkt_t w;
  assign w = mk(d);
  assign q = w.slot[1].a;
endmodule
