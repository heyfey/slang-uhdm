package p;
  parameter int BW = 1;
  parameter int PW = 3;
  typedef struct packed { logic [1:0] sel; logic [BW+PW-1:0] addr; } pa_t;
  parameter pa_t PS = '{ sel: 2'd1, addr: 4'd3 };
endpackage
module m import p::*; (output logic o);
  localparam pa_t X = '{ sel: 2'd0, addr: 4'd2 };
  assign o = X[0];
endmodule
module top(output logic [1:0] o);
  m u(.o(o));
endmodule
