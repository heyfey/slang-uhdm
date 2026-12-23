package pkg;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
endpackage
module ch #(parameter type T = logic) (output logic [31:0] o);
  localparam T [1:0] P = '{'{a: 8'd1, b: 8'd2}, '{a: 8'd3, b: 8'd4}};
  assign o = P;
endmodule
module dut (output logic [31:0] o);
  typedef pkg::s_t sa_t;
  ch #(.T(pkg::s_t)) u (.o(o));
endmodule
