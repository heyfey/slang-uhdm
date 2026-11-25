module dut (input logic [3:0] s, output logic [3:0] w);
  logic [3:-0] r;
  assign r = s;
  assign w = r;
endmodule
