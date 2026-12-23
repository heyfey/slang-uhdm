package p1;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  parameter s_t X = {2'b01, 2'b10};
endpackage
module dut (output logic [1:0] o);
  assign o = p1::X.a;
endmodule
