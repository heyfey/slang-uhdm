module dut(input logic [9:0] a, output logic [9:0] y);
  typedef struct packed { logic [3:0] f; logic g; } s_t;
  typedef s_t s2_t;
  typedef s2_t [1:0] s3_t;
  wire s3_t x;
  assign x = a;
  assign y = x;
endmodule
