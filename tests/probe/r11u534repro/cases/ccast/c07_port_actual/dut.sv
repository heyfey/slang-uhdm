module child(input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule
module dut(input logic [7:0] a, output logic [7:0] y);
  child u(.a(const'(a)), .y(y));
endmodule
