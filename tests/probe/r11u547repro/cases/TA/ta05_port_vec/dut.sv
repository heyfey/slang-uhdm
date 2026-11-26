// § typeParamArrLeafIsVar547 boundary: a type parameter bound to a logic vector, port array
module prod #(parameter type T = logic) (input logic [7:0] d, output T o [1:0]);
  assign o[0] = d;
  assign o[1] = ~d;
endmodule
module dut(input logic [7:0] d, output logic [7:0] y);
  logic [7:0] a [1:0];
  prod #(.T(logic [7:0])) u (.d(d), .o(a));
  assign y = a[1];
endmodule
