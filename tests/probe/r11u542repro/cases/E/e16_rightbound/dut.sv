module dut #(parameter int Depth = 8) (
  input  logic [7:$clog2(Depth)] a,
  output logic [7:$clog2(Depth)] b);
  assign b = a;
endmodule
