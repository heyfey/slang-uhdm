module dut (output [7:0] o);
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam s_t X [2] = '{'{a: 8'h1, b: 8'h2}, '{a: 8'h3, b: 8'h4}};
  assign o = X[1].a;
endmodule
