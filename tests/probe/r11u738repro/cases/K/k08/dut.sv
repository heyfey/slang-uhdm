`define INNER(N_) logic N_;
`define OUTER(N_) `INNER(i_``N_) `INNER(j_``N_)
module dut (input logic a, input logic b, output logic o);
  logic y;
  `OUTER(p)
  logic z;
  assign y = a; assign z = b; assign i_p = a; assign j_p = b;
  assign o = y | z | i_p | j_p;
endmodule
