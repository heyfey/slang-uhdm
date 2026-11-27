interface types;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } hdr_t;
endinterface
// a module signal of the same name as the local
module child(types t, input logic [7:0] d, output logic [2:0] y);
  typedef t.hdr_t hdr_t;
  logic h;
  assign h = d[0];
  function automatic logic [2:0] pick(logic [7:0] v);
    hdr_t h;
    h = hdr_t'(v);
    return h.a;
  endfunction
  assign y = pick(d);
endmodule
module top(input logic [7:0] d, output logic [2:0] y);
  types t();
  child c (.t(t), .d(d), .y(y));
endmodule
