interface types;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } hdr_t;
endinterface
// task local, task called from an initial block and from always_comb
module child(types t, input logic [7:0] d, output logic [2:0] y);
  typedef t.hdr_t hdr_t;
  task automatic pick(input logic [7:0] v, output logic [2:0] o);
    hdr_t hh;
    hh = hdr_t'(v);
    o = hh.a;
  endtask
  logic [2:0] q;
  initial pick(8'h0, q);
  always_comb pick(d, y);
endmodule
module top(input logic [7:0] d, output logic [2:0] y);
  types t();
  child c (.t(t), .d(d), .y(y));
endmodule
