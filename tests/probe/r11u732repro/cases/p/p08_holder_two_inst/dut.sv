package pkg;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
endpackage
module ch (input pkg::s_t [1:0] i, output logic [31:0] o);
  assign o = i;
endmodule
module m (output logic [31:0] o);
  typedef pkg::s_t r_t;
  localparam r_t [1:0] P = '{'{a: 8'd1, b: 8'd2}, '{a: 8'd3, b: 8'd4}};
  ch c1 (.i(P), .o(o));
endmodule
module dut (output logic [31:0] o1, output logic [31:0] o2, output logic [31:0] o3);
  m u1 (.o(o1));
  m u2 (.o(o2));
  m u3 (.o(o3));
endmodule
