// landing 890 z01: typedefs of the compilation unit and of a package used by ports, nets and parameters of submodules
typedef logic [3:0] nib_t;
typedef logic signed [7:0] sbyte_t;
typedef nib_t alias_t;
typedef enum logic [1:0] {A0, A1, A2} sel_t;
typedef struct packed { logic [3:0] hi; logic [3:0] lo; } pair_t;
package pk;
  typedef logic [5:0] six_t;
endpackage
module leaf (input nib_t a, input sbyte_t b, output alias_t c, input sel_t s, input pair_t p, input pk::six_t x);
  nib_t local_n;
  assign local_n = a ^ p.lo;
  assign c = (s == A1) ? local_n : b[3:0];
endmodule
module mid (input nib_t a, output alias_t c);
  sbyte_t bb;
  pair_t  pp;
  pk::six_t xx;
  assign bb = {a, a};
  assign pp = {a, a};
  assign xx = {2'b00, a};
  leaf u0 (.a(a), .b(bb), .c(c), .s(A1), .p(pp), .x(xx));
endmodule
module dut (input [3:0] a, output [3:0] c0, output [3:0] c1);
  mid m0 (.a(a), .c(c0));
  mid m1 (.a(~a), .c(c1));
endmodule
