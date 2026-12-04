interface ifc #(parameter int W = 8);
  typedef logic [W-1:0] t_t;
  typedef struct packed { struct packed { t_t a; } in; logic c; } s_t;
  s_t x;
endinterface
module dut (output logic [31:0] o);
  ifc #(.W(3)) i();
  assign o = i.x;
endmodule
