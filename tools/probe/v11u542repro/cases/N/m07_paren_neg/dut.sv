module dut (input logic [5:0] s, output logic [5:0] w);
  logic [3:(-2)] r;
  assign r = s;
  assign w = r;
endmodule
