interface types;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } hdr_t;
endinterface
// the return variable of a function returning the interface typedef, written by name
module child(types t, input logic [7:0] d, output logic [2:0] y);
  typedef t.hdr_t hdr_t;
  function automatic hdr_t pick(logic [7:0] v);
    pick = hdr_t'(v);
  endfunction
  hdr_t w;
  assign w = pick(d);
  assign y = w.a;
endmodule
module top(input logic [7:0] d, output logic [2:0] y);
  types t();
  child c (.t(t), .d(d), .y(y));
endmodule
