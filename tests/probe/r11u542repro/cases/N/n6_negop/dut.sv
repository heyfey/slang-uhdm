module dut (input logic [3:0] s, output logic [3:0] w);
  logic [3:-1-1] r;
  assign r = {s, 2'b11};
  assign w = r[3:0];
endmodule
