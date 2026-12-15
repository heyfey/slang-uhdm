`define SIG(NAME_) wire NAME_;
module dut (input logic a, input logic b, output logic o);
  `SIG(x)
  wire z;
  assign x = a;
  assign z = a | b;
  assign o = z & x;
endmodule
