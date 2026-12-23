package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module dut #(parameter type T = pk::s_t, parameter T X [2] = '{'{a: 4'h1, b: 4'h2}, '{a: 4'h3, b: 4'h4}}) (output logic [3:0] o);
  assign o = X[1].a;
endmodule
