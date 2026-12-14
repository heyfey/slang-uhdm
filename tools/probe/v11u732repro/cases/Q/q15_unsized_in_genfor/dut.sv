package pkg;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
endpackage
module ch (input pkg::s_t [1:0] i, output logic [31:0] o);
  assign o = i;
endmodule
module dut (output logic [31:0] o [3]);
  typedef pkg::s_t r_t;
  localparam r_t [1:0] P = '{'{a: 'd1, b: 'h2}, '{a: 3, b: 4}};
  for (genvar k = 0; k < 3; k++) begin : g
    ch c1 (.i(P), .o(o[k]));
  end
endmodule
