interface types;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } hdr_t;
endinterface
// local in a function called from always_ff
module child(types t, input logic [7:0] d, output logic [2:0] y);
  typedef t.hdr_t hdr_t;
  logic clk;
  function automatic logic [2:0] pick(logic [7:0] v);
    hdr_t h;
    h = hdr_t'(v);
    return h.a;
  endfunction
  always_ff @(posedge clk) y <= pick(d);
endmodule
module top(input logic [7:0] d, output logic [2:0] y);
  types t();
  child c (.t(t), .d(d), .y(y));
endmodule
