package p;
  parameter int W = 8;
  typedef union packed { logic [W-1:0] a; logic [W-1:0] b; } u_t;
endpackage
module dut (output logic [31:0] o);
  p::u_t x;
  assign o = x;
endmodule
