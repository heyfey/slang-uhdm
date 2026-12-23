`define SIG(NAME_) logic NAME_;
module dut (input logic a, input logic b, output logic o);
  logic x;
  logic z;
  assign z = a | b;
  assign o = z;
endmodule
