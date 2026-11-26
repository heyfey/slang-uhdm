// control for § typeParamArrLeafIsVar547: a struct with an enum member is a var anyway
package pk;
  typedef enum logic [1:0] { A, B, C } e_t;
  typedef struct packed { e_t k; logic [7:0] id; } resp_t;
endpackage
module mid #(parameter type T = logic) (input logic [9:0] d, output logic [9:0] o);
  T arb [1:0];
  assign arb[0] = d;
  assign arb[1] = ~d;
  assign o = arb[0];
endmodule
module dut(input logic [9:0] d, output logic [9:0] o);
  mid #(.T(pk::resp_t)) u (.d(d), .o(o));
endmodule
