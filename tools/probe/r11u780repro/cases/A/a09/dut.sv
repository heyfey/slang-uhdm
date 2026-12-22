module child #(parameter type id_t = logic) (input logic [15:0] a, output logic [15:0] o);
  typedef struct packed { logic [1:0] f; } s_t;
  localparam type rt_t = s_t [3:0];
  rt_t [1:0] x;
  assign x = a;
  assign o = x;
endmodule
module dut(input logic [15:0] a, output logic [15:0] o);
  child #(.id_t(logic [1:0])) u (.a(a), .o(o));
endmodule
