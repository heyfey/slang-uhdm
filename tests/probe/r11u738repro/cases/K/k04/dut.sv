`define SIG(NAME_) \
    logic fcov_``NAME_;
module dut (input logic a, input logic b, output logic o);
  `SIG(x)
  logic z;
  assign z = a | b;
  assign o = z;
endmodule
