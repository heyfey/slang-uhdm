interface types;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } hdr_t;
endinterface
// two whole writes of the local, then a whole read
module child(types t, input logic [7:0] d, output logic [2:0] y);
  typedef t.hdr_t hdr_t;
  function automatic logic [7:0] pick(logic [7:0] v);
    hdr_t h;
    h = hdr_t'(v);
    h = hdr_t'(v ^ 8'h5a);
    return h;
  endfunction
  logic [7:0] w;
  assign w = pick(d);
  assign y = w[2:0];
endmodule
module top(input logic [7:0] d, output logic [2:0] y);
  types t();
  child c (.t(t), .d(d), .y(y));
endmodule
