// typeParamArrLeafIsVar547: v11u547 attack TA/d15_output_port_vec_default_ctl
module prod #(parameter type T = logic [7:0]) (input logic [7:0] d, output T o [1:0]);
  assign o[0] = d;
  assign o[1] = ~d;
endmodule
module dut(input logic [7:0] d, output logic [7:0] y);
  logic [7:0] a [1:0];
  prod u (.d(d), .o(a));
  assign y = a[1];
endmodule
