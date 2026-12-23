package p;
  typedef struct packed { logic [3:0] o; logic [3:0] s; } t;
  parameter t [1:0] P = '{'{o: 4'd1, s: 4'd2}, '{o: 4'd0, s: 4'd3}};
  parameter t Q = '{o: 4'd1, s: 4'd2};
endpackage
module dut import p::*; (input logic [15:0] w, output logic [15:0] o, output logic [3:0] r);
  assign o[P[1].o+3:P[1].o] = '1;
endmodule
