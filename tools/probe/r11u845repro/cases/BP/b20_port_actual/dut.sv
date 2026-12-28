module sub(input logic [31:0] a, output logic [31:0] n);
  assign n = a;
endmodule

module top(output logic [31:0] n);
  parameter p = 16'h1234;
  sub u(.a($bits(p)), .n(n));
endmodule
