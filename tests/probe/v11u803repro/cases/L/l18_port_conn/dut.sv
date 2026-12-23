`define TG(Q) Q``.value
module sub(input logic [3:0] i, output logic o); assign o = ^i; endmodule
module top(output logic y);
  struct packed { logic [3:0] value; } rq;
  assign rq = 4'h5;
  sub u(.i(`TG(rq)), .o(y));
endmodule
