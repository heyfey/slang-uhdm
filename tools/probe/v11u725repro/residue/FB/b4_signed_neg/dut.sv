package p;
  typedef struct packed { logic [7:0] a; logic signed [3:0] sg; } s_t;
  parameter s_t CC [2] = '{'{a: 8'h1, sg: -4'sd3}, '{a: 8'h3, sg: 4'sd1}};
endpackage
module dut #(parameter p::s_t X [2] = p::CC) (output logic [3:0] o);
  assign o = X[0].sg;
endmodule
