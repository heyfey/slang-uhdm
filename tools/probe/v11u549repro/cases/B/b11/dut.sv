interface types;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } hdr_t;
endinterface
// local of the interface typedef inside a function of an interface that has the port
interface wrap(types t, input logic [7:0] d);
  typedef t.hdr_t hdr_t;
  logic [2:0] y;
  function automatic logic [2:0] pick(logic [7:0] v);
    hdr_t h;
    h = hdr_t'(v);
    return h.a;
  endfunction
  assign y = pick(d);
endinterface
module top(input logic [7:0] d, output logic [2:0] y);
  types t();
  wrap w (.t(t), .d(d));
  assign y = w.y;
endmodule
