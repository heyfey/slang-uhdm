package p;
  typedef union packed { logic [7:0] a; logic [7:0] b; } s_t;
  parameter s_t CC [2] = '{8'h1, 8'h2};
endpackage
module dut #(parameter p::s_t X [2] = p::CC) (output logic [7:0] o);
  assign o = X[1].b;
endmodule
