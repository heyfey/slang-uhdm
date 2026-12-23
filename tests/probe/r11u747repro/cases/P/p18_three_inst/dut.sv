`define TG(Q, I) Q``.value[I]
module m(input logic [1:0] i, output logic y);
  struct packed { logic [3:0] value; } rq;
  assign rq = 4'h5;
  assign y = `TG(rq, i) & 1'b1;
endmodule
module top(input logic [1:0] i, output logic [2:0] y);
  m u0(.i(i), .y(y[0]));
  m u1(.i(i), .y(y[1]));
  m u2(.i(i), .y(y[2]));
endmodule
