// typeParamArrLeafIsVar547: v11u547 attack TA/d06_wire_net
package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module mid #(parameter type T = logic) (input logic [7:0] d, output logic [7:0] o);
  wire T w [1:0];
  assign w[0] = d;
  assign w[1] = ~d;
  assign o = w[0] ^ w[1];
endmodule
module dut(input logic [7:0] d, output logic [7:0] o);
  mid #(.T(pk::s_t)) u (.d(d), .o(o));
endmodule
