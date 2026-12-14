package p;
  typedef struct packed { logic [7:0] a; logic f; } s_t;
  parameter s_t CC [2] = '{'{a: 8'h1, f: 1'b1}, '{a: 8'h3, f: 1'b0}};
endpackage
module dut #(parameter p::s_t X [2] = p::CC) (output logic o);
  assign o = X[0].f;
endmodule
