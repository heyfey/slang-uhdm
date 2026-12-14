package pkg;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
endpackage
module ch #(parameter pkg::s_t [1:0] Q = '0) (output logic [31:0] o);
  assign o = Q;
endmodule
module dut (output logic [31:0] o);
  typedef pkg::s_t r_t;
  localparam r_t [1:0] P = '{'{a: 8'd1, b: 8'd2}, '{a: 8'd3, b: 8'd4}};
  ch #(.Q(P)) c1 (.o(o));
endmodule
