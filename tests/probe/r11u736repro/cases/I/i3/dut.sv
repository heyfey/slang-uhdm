package p;
  parameter int BW = 1;
  parameter int PW = 3;
  typedef struct packed { logic [1:0] sel; logic [BW+PW-1:0] addr; } pa_t;
  parameter pa_t PS = '{ sel: 2'd1, addr: 4'd3 };
endpackage
module m import p::*; (output logic o);
  pa_t v;
  assign v = '0;
  assign o = v[0];
endmodule
module top(output logic [1:0] o);
  m u(.o(o));
endmodule
