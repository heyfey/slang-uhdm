interface intf;
  typedef enum logic [1:0] { IDLE, BUSY, DONE } st_t;
  st_t s;
endinterface
module m(intf p, output logic o);
  typedef p.st_t st_t;
  st_t x;
  assign x = p.s;
  assign o = x[0];
endmodule
module top(output logic o);
  intf i();
  m u(.p(i), .o(o));
endmodule
