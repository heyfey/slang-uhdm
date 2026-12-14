package pkg;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
endpackage
module ch (input logic [15:0] i, output logic [15:0] o);
  assign o = i;
endmodule
module dut (output logic [15:0] o);
  typedef struct packed { logic [7:0] a; logic [7:0] b; } own_t;
  localparam pkg::s_t P = '{a: 8'd1, b: 8'd2};
  ch c1 (.i(P), .o(o));
endmodule
