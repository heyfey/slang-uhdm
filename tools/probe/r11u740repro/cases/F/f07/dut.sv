package p;
  typedef struct packed { logic [3:0] o; logic [3:0] s; } i_t;
  parameter i_t [1:0] P = '{ '{o: 4'd1, s: 4'd1}, '{o: 4'd0, s: 4'd1} };
  parameter int A [2] = '{1, 3};
  parameter int Q = 1;
endpackage
module sub (input logic [7:0] d, output logic [7:0] q);
  assign q = d;
endmodule
module dut import p::*; (input logic [15:0] x, output logic [15:0] y);
  for (genvar k = 0; k < 2; k++) begin : g
    sub u (.d(x[P[k].o*8 +: P[k].s*8]), .q(y[k*8 +: 8]));
  end
endmodule
