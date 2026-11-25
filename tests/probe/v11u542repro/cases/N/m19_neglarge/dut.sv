module dut (input logic [11:0] s, output logic [11:0] w);
  logic [1:-10] r;
  assign r = s;
  assign w = r;
endmodule
