package p;
  typedef struct packed { logic [1:0] a; logic [2:0] b; } s_t;
  parameter s_t A [2] = '{'{a: 2'd1, b: 3'd2}, '{a: 2'd3, b: 3'd4}};
endpackage
module dut #(parameter p::s_t P [2] = p::A) (output logic [4:0] y);
  assign y = P[0] ^ P[1];
endmodule
