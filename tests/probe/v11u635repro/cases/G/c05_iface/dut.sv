interface ifc;
  typedef logic [3:0] t;
  typedef struct packed { t a; logic b; } s_t;
  s_t s;
endinterface
module top(output logic [4:0] o);
  ifc i();
  assign o = i.s;
endmodule
