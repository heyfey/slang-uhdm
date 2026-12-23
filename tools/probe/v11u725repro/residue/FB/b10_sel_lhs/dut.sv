package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  parameter s_t CC [2] = '{'{a: 8'h1, b: 8'h2}, '{a: 8'h3, b: 8'h4}};
endpackage
module dut #(parameter p::s_t X [2] = p::CC) (output logic [7:0] o [2]);
  assign o[0] = X[1].b;
  assign o[1] = X[0].a;
endmodule
