// typeParamArrLeafIsVar547: v11u547 attack TA/d14_input_wire_port
package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module cons #(parameter type T = logic) (input wire T i [1:0], output logic [7:0] o);
  assign o = i[0] ^ i[1];
endmodule
module dut(input logic [7:0] d, output logic [7:0] o);
  pk::s_t a [1:0];
  assign a[0] = d;
  assign a[1] = ~d;
  cons #(.T(pk::s_t)) u (.i(a), .o(o));
endmodule
