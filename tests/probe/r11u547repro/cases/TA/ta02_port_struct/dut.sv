// § typeParamArrLeafIsVar547: an output port array of a type parameter bound to a struct
package pk;
  typedef struct packed { logic [1:0] err; logic [7:0] id; } resp_t;
endpackage
module prod #(parameter type T = logic) (input logic [9:0] d, output T o [1:0]);
  assign o[0] = d;
  assign o[1] = ~d;
endmodule
module dut(input logic [9:0] d, output logic [9:0] y);
  pk::resp_t a [1:0];
  prod #(.T(pk::resp_t)) u (.d(d), .o(a));
  assign y = a[0];
endmodule
