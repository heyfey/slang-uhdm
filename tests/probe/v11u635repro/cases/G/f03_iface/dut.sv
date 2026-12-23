interface ifc;
  typedef logic [1:0] t;
  typedef struct packed { t [1:0] a; logic b; } s_t;
  s_t s;
endinterface
module top(output logic [4:0] o);
  ifc i();
  assign o = i.s;
endmodule
