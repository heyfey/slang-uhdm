interface ifc #(parameter type T = logic);
  typedef struct packed { logic x; T [1:0] f; } r_t;
  r_t v;
endinterface
module dut (output logic o);
  ifc i ();
  assign o = i.v.x;
endmodule
