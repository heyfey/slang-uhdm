package p;
  typedef enum logic [1:0] { E0, E1, E2 } e_t;
  parameter e_t A [3] = '{E2, E0, E1};
endpackage
module dut #(parameter p::e_t P [3] = p::A) (output logic [1:0] y);
  assign y = P[0];
endmodule
