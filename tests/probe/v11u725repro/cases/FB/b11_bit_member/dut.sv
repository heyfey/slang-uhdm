package p;
  typedef struct packed { bit [7:0] a; bit [7:0] b; } s_t;
  parameter s_t CC [2] = '{'{a: 8'h1, b: 8'h2}, '{a: 8'h3, b: 8'h4}};
endpackage
module dut #(parameter p::s_t X [2] = p::CC) (output logic [7:0] o);
  assign o = X[1].b;
endmodule
