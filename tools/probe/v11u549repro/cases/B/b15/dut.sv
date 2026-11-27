interface types;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } hdr_t;
endinterface
// local named like a module net declared AFTER the function
module child(types t, input logic [7:0] d, output logic [2:0] y);
  typedef t.hdr_t hdr_t;
  function automatic logic [2:0] pick(logic [7:0] v);
    hdr_t hx;
    hx = hdr_t'(v);
    return hx.a;
  endfunction
  assign y = pick(d);
  wire [7:0] hx;
  assign hx = d;
endmodule
module top(input logic [7:0] d, output logic [2:0] y);
  types t();
  child c (.t(t), .d(d), .y(y));
endmodule
