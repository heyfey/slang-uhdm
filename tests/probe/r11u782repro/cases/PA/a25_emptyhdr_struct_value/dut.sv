// § hdrListImportPaLast782 (a packed struct package parameter shadowed by a body localparam: the order only, the value is no scalar constant)
package p;
  typedef struct packed { logic [3:0] lo; logic [3:0] hi; } cfg_t;
  localparam cfg_t K = '{lo: 4'd1, hi: 4'd2};
endpackage
module m import p::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam cfg_t K = '{lo: 4'd1, hi: 4'd2};
  assign r = a[K.lo +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  m u (.a(a), .r(r));
endmodule
