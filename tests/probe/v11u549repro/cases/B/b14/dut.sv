interface types;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } hdr_t;
endinterface
// local used in a for loop and an if condition
module child(types t, input logic [7:0] d, output logic [2:0] y);
  typedef t.hdr_t hdr_t;
  function automatic logic [2:0] pick(logic [7:0] v);
    hdr_t h;
    logic [2:0] r;
    r = '0;
    for (int i = 0; i < 2; i++) begin
      h = hdr_t'(v >> i);
      if (h.a != 0) r = r ^ h.a;
    end
    return r;
  endfunction
  assign y = pick(d);
endmodule
module top(input logic [7:0] d, output logic [2:0] y);
  types t();
  child c (.t(t), .d(d), .y(y));
endmodule
