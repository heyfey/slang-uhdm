interface ifc #(parameter int W = 8);
  typedef logic [W-1:0] t_t;
  typedef struct packed { t_t a; logic v; } s_t;
  s_t d;
  modport m (output d);
endinterface
module dut (output logic [31:0] o);
  ifc #(.W(6)) i();
  assign i.d = '1;
  assign o = i.d;
endmodule
