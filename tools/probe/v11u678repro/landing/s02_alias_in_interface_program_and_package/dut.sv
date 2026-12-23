package pk;
  typedef struct packed { logic [1:0] x; logic y; } ps_t;
  typedef ps_t pa_t;
endpackage
interface ifc;
  typedef struct packed { logic c; logic d; } is_t;
  typedef is_t ia_t;
  wire ia_t n;
  ia_t v;
endinterface
program pg(input logic [1:0] i);
  typedef struct packed { logic c; logic d; } gs_t;
  typedef gs_t ga_t;
  wire ga_t n;
  assign n = i;
endprogram
module top(input logic [2:0] i, output logic [2:0] o);
  import pk::*;
  typedef ps_t la_t;
  typedef pk::pa_t lb_t;
  wire la_t n1;
  wire lb_t n2;
  wire pa_t n3;
  ifc u();
  pg g(.i(i[1:0]));
  assign n1 = i;
  assign n2 = n1;
  assign n3 = n2;
  assign u.n = n3[1:0];
  assign o = n3;
endmodule
