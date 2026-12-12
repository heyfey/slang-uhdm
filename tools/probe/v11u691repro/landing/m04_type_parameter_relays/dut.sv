package pk;
  typedef struct packed { logic a; logic [2:0] b; } s_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
endpackage
module leaf #(parameter type T = logic) (input T a, output logic o);
  assign o = ^a;
endmodule
module leaf2 #(parameter type T = logic [1:0]) (input T a, output T o);
  assign o = a;
endmodule
module mid #(parameter type T = logic) (input T a, output logic o);
  leaf #(.T(T)) u (.a(a), .o(o));
endmodule
module dut #(parameter int W = 4, parameter type T = logic [W-1:0], parameter type S = pk::s_t,
             parameter type B = bit [W-1:0], parameter type E = pk::e_t, parameter type L = logic [3:0])
  (input T a, input S s, input B b, input E e, input L l, output logic [12:0] o, output T o2);
  leaf #(.T(T)) u0 (.a(a), .o(o[0]));
  leaf #(.T(T)) u1 (.a(a), .o(o[1]));
  leaf #(T) u2 (.a(a), .o(o[2]));
  leaf2 #(.T(T)) u3 (.a(a), .o(o2));
  mid #(.T(T)) u4 (.a(a), .o(o[3]));
  mid #(.T(T)) u4b (.a(a), .o(o[4]));
  leaf #(.T(S)) u5 (.a(s), .o(o[5]));
  leaf #(.T(S)) u6 (.a(s), .o(o[6]));
  leaf #(.T(B)) u7 (.a(b), .o(o[7]));
  leaf #(.T(B)) u8 (.a(b), .o(o[8]));
  leaf #(.T(E)) u9 (.a(e), .o(o[9]));
  leaf #(.T(E)) u10 (.a(e), .o(o[10]));
  leaf #(.T(L)) u11 (.a(l), .o(o[11]));
  leaf #(.T(L)) u12 (.a(l), .o(o[12]));
endmodule
module top (input logic [3:0] a, input pk::s_t s, input bit [3:0] b, input pk::e_t e, output logic [12:0] o0, o1, output logic [3:0] p0, output logic [5:0] p1);
  dut x0 (.a(a), .s(s), .b(b), .e(e), .l(a), .o(o0), .o2(p0));
  dut #(.W(6)) x1 (.a({a, 2'b0}), .s(s), .b({b, 2'b0}), .e(e), .l(a), .o(o1), .o2(p1));
endmodule
