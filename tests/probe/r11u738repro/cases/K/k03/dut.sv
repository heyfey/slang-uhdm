module dut (input logic a, input logic b, output logic o);
  logic fcov_x;
  assign fcov_x = a & b;
  logic z;
  assign z = a | b;
  assign o = z;
endmodule
