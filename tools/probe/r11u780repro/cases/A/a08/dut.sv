module child #(parameter type id_t = logic) (input logic [15:0] a, output logic [15:0] o);
  typedef enum logic [1:0] { E0, E1 } e_t;
  typedef e_t [3:0] rt_t;
  rt_t [1:0] x;
  assign x = a;
  assign o = x;
endmodule
module dut(input logic [15:0] a, output logic [15:0] o);
  child #(.id_t(logic [1:0])) u (.a(a), .o(o));
endmodule
