package p;
  typedef struct packed { logic [7:0] a; int n; } s_t;
  parameter s_t CC [2] = '{'{a: 8'h1, n: 7}, '{a: 8'h3, n: 9}};
endpackage
module dut #(parameter p::s_t X [2] = p::CC) (output logic [15:0] o);
  assign o = X[1].n;
endmodule
