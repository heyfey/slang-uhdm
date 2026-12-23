module dut (input logic [3:0] s, output logic [3:0] w);
  logic [-1:-4] r;
  assign r = s;
  assign w = r;
endmodule
