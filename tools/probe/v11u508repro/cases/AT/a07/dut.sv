interface ifc #(parameter int a = 3) ();
  localparam int b = a + 1;
  typedef enum logic [b-1:0] { e0, e1 } e_t;
  e_t s;
endinterface
module top;
  ifc #(.a(5)) i0 ();
  ifc #(.a(9)) i1 ();
endmodule
