module leaf(input logic [3:0] x, input logic [3:0] y, output logic [7:0] q);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  function automatic s_t f(input logic [3:0] p, input logic [3:0] q0);
    s_t r;
    r.a = p;
    r.b = q0;
    return r;
  endfunction
  assign q = f(x, y);
endmodule
module mid(input logic [3:0] x, input logic [3:0] y, output logic [7:0] q);
  leaf u (.x(x), .y(y), .q(q));
endmodule
module top(input logic [3:0] x, input logic [3:0] y, output logic [7:0] o [5]);
  for (genvar g = 0; g < 3; g++) begin : l
    leaf c (.x(x), .y(y), .q(o[g]));
  end
  mid m0 (.x(x), .y(y), .q(o[3]));
  mid m1 (.x(y), .y(x), .q(o[4]));
endmodule
