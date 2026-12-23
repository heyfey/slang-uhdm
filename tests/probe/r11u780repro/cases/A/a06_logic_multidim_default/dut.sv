module child #(parameter type id_t = logic, parameter type rt_t = logic [1:0][3:0]) (input logic [15:0] a, output logic [15:0] o);
  rt_t [1:0] x;
  assign x = a;
  assign o = x;
endmodule
module dut(input logic [15:0] a, output logic [15:0] o);
  child #(.rt_t(logic [3:0][1:0])) u (.a(a), .o(o));
endmodule
