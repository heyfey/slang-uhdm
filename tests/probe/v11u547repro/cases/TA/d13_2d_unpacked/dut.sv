// typeParamArrLeafIsVar547: v11u547 attack TA/d13_2d_unpacked
package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module mid #(parameter type T = logic) (input logic [7:0] d, output logic [7:0] o);
  T m [1:0][1:0];
  assign m[0][0] = d;
  assign m[0][1] = ~d;
  assign m[1][0] = d;
  assign m[1][1] = d;
  assign o = m[0][0] ^ m[1][1];
endmodule
module dut(input logic [7:0] d, output logic [7:0] o);
  mid #(.T(pk::s_t)) u (.d(d), .o(o));
endmodule
