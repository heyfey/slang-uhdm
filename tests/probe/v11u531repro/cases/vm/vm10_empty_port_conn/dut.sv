module child(input logic a, output logic y); assign y = a; endmodule
module dut (input logic a, output logic [3:0] y);
  localparam int CH = 2;
  child c1[2*CH](.a(a), .y());
  assign y = '0;
endmodule
