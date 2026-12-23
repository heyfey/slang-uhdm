module child(input logic a, input logic b, output logic y); assign y = a & b; endmodule
module dut (input logic a, output logic [3:0] y);
  child c1[4](.a(), .y(y), .b());
endmodule
