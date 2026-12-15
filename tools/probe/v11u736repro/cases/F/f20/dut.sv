package cfg;
  parameter int AW = 2;
  parameter bit [AW-1:0] HI = 2'd2;
  parameter logic [1:0] LO = 2'b01;
  typedef struct packed { logic en; logic [AW+1:0] addr; } r_t;
  parameter r_t R [2] = '{ '{ en: 1'b1, addr: {HI, LO} }, '{ en: 1'b0, addr: {LO, HI} } };
endpackage
module sub import cfg::*; (output logic [2:0] o);
  for (genvar k = 0; k < 3; k++) begin : g
    assign o[k] = R[k % 2].addr[k];
  end
endmodule
module top(output logic [2:0] o);
  sub u(.o(o));
endmodule
