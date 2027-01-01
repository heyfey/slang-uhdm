package q;
  typedef struct packed { logic [3:0] a; logic b; } u_t;
endpackage
package p;
  typedef q::u_t v_t;
endpackage
module t(input logic [4:0] v, output logic [4:0] o);
  wire p::v_t w;
  assign w = v;
  assign o = w;
endmodule
