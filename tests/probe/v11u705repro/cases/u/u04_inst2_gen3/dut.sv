package p;
  parameter int N = 2;
  typedef struct packed { logic a; logic b; } s_t;
  function automatic logic [3:0] f(logic [3:0] x);
    s_t [N-1:0] loc;
    loc = x;
    return loc;
  endfunction
endpackage
module ch (input logic [3:0] i, output logic [3:0] o);
  assign o = p::f(i);
endmodule
module top (input logic [3:0] i, output logic [3:0] o [5]);
  ch a (.i(i), .o(o[0]));
  ch b (.i(~i), .o(o[1]));
  for (genvar g = 2; g < 5; g++) begin : gl
    ch c (.i(i ^ 4'(g)), .o(o[g]));
  end
endmodule
