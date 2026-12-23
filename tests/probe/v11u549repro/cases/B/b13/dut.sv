interface types;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } hdr_t;
endinterface
// plain (non-interface) struct typedef local: no ref_var, control
module child(types t, input logic [7:0] d, output logic [2:0] y);
  typedef struct packed { logic [2:0] a; logic [4:0] b; } loc_t;
  function automatic logic [2:0] pick(logic [7:0] v);
    loc_t h;
    h = loc_t'(v);
    return h.a;
  endfunction
  assign y = pick(d);
endmodule
module top(input logic [7:0] d, output logic [2:0] y);
  types t();
  child c (.t(t), .d(d), .y(y));
endmodule
