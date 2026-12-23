package pk;
  typedef struct packed { logic [2:0] x; logic y; } p_t;
endpackage
module leaf #(parameter type T = logic) (input T a, output T o);
  assign o = ~a;
endmodule
module mid #(parameter type T = logic) (input T a, output T o);
  T w;
  assign w = a;
  leaf #(.T(T)) l (.a(w), .o(o));
endmodule
module src #(parameter int W = 4, parameter type T = logic [W-1:0]) (input T a, output T o0, output T o1);
  mid #(.T(T)) u0 (.a(a), .o(o0));
  mid #(.T(T)) u1 (.a(a), .o(o1));
endmodule
module srs #(parameter type T = pk::p_t) (input T a, output T o0);
  mid #(.T(T)) u0 (.a(a), .o(o0));
endmodule
module dut (input logic [7:0] a, input logic [3:0] b, output logic [7:0] o0, output logic [7:0] o1,
            output logic [3:0] p0, output logic [3:0] p1, output logic [3:0] q0, output logic [3:0] r [2]);
  src #(.W(8), .T(logic [7:0])) s0 (.a(a), .o0(o0), .o1(o1));
  src s1 (.a(b), .o0(p0), .o1(p1));
  srs s2 (.a(b), .o0(q0));
  for (genvar g = 0; g < 2; g++) begin : gl
    srs #(.T(pk::p_t)) s3 (.a(b), .o0(r[g]));
  end
endmodule
