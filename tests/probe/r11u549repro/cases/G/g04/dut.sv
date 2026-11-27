interface types;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } hdr_t;
endinterface
// a task with the local, called from always_comb
module child(types t, input logic [7:0] d, output logic [2:0] y);
  typedef t.hdr_t hdr_t;
  task automatic pick(input logic [7:0] v, output logic [2:0] o);
    hdr_t h;
    h = hdr_t'(v);
    o = h.a;
  endtask
  always_comb pick(d, y);
endmodule
module top(input logic [7:0] d, output logic [2:0] y);
  types t();
  child c (.t(t), .d(d), .y(y));
endmodule
