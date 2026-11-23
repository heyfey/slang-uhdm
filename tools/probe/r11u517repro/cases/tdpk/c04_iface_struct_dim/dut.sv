interface ifc #(parameter int N = 2) ();
  typedef struct packed { logic a; } e_t;
  typedef e_t [N-1:0] d_t;
  d_t x;
endinterface
module top (output logic [7:0] o);
  ifc #(.N(4)) i ();
  assign i.x = '1;
  assign o = 8'(i.x);
endmodule
