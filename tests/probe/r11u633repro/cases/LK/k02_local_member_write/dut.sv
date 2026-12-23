// local written by member select only, the typedef declared in the module
module child(input logic [7:0] d, output logic [2:0] y);
  typedef struct packed { logic [2:0] a; logic [4:0] b; } hdr_t;
  function automatic logic [2:0] pick(logic [7:0] v);
    hdr_t h;
    h.a = v[2:0];
    h.b = v[7:3];
    return h.a;
  endfunction
  assign y = pick(d);
endmodule
module top(input logic [7:0] d, output logic [2:0] y);
  child c (.d(d), .y(y));
endmodule
