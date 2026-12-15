`define SA(N_, E_) wire N_ = E_;
module dut (input logic a, input logic b, output logic o);
  wire y = b;
  `SA(x, a)
  wire z = a ^ b;
  assign o = y | z | x;
endmodule
