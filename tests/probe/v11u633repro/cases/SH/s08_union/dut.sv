interface intf;
  typedef union packed { logic [7:0] w; logic [3:0][1:0] q; } u_t;
  u_t d;
endinterface
module m(intf p, output logic [7:0] o);
  typedef p.u_t u_t;
  u_t x;
  assign x = p.d;
  assign o = x.w;
endmodule
module top(output logic [7:0] o);
  intf i();
  m u(.p(i), .o(o));
endmodule
