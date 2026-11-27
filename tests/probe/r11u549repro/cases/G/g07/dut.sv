interface types;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } hdr_t;
endinterface
// the local in a function of an interface-port module with a plain (non-interface) typedef local beside it
module child(types t, input logic [7:0] d, output logic [2:0] y);
  typedef t.hdr_t hdr_t;
  typedef logic [7:0] w_t;
  function automatic logic [2:0] pick(logic [7:0] v);
    w_t q;
    hdr_t h;
    q = v;
    h = hdr_t'(q);
    return h.a;
  endfunction
  assign y = pick(d);
endmodule
module top(input logic [7:0] d, output logic [2:0] y);
  types t();
  child c (.t(t), .d(d), .y(y));
endmodule
