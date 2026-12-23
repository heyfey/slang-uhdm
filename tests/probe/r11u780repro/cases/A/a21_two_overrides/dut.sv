module child #(parameter type id_t = logic, localparam type rt_t = id_t [3:0]) (input logic [15:0] a, output logic [15:0] o);
  rt_t [1:0] x;
  assign x = a;
  assign o = x;
endmodule
module dut(input logic [15:0] a, output logic [15:0] o, output logic [15:0] p);
  child #(.id_t(logic [1:0])) u (.a(a), .o(o));
  child #(.id_t(logic [2:0])) v (.a(a), .o(p));
endmodule
