package p;
  typedef struct packed { logic [1:0] a; logic [2:0] b; } s_t;
  parameter s_t A [2] = '{'{2'd1, 3'd2}, '{2'd3, 3'd4}};
endpackage
module dut #(parameter p::s_t P [2] = p::A) (output logic [4:0] y);
  assign y = P[1];
endmodule
