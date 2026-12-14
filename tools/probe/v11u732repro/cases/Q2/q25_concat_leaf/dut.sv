package pkg;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
endpackage
module ch (input pkg::s_t [1:0] i, output logic [31:0] o);
  assign o = i;
endmodule
module dut (output logic [31:0] o);
  typedef pkg::s_t r_t;
  localparam logic [7:0] B = 8'd7;
  localparam r_t [1:0] P = '{'{a: {4'd1, 4'd2}, b: 8'd2}, '{a: 8'd3, b: 8'd4}};
  ch c1 (.i(P), .o(o));
endmodule
