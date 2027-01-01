// landing 881 z03: string and real parameters, a macro inside a string, a time value
`define NAME top
`define TXT "hello"
module dut;
  parameter        S0 = "abc";
  parameter [31:0] S1 = "wxyz";
  parameter string S2 = "a b\tc";
  parameter        S3 = `TXT;
  parameter        S4 = "`NAME.mem";
  parameter real   R0 = 1.5;
  parameter real   R1 = 2;
  parameter        R2 = 3.0e2;
  parameter integer I0 = 2.5;
  localparam       L0 = S0;
  localparam real  L1 = R0 * 2.0;
  reg [8*5:1] str = `TXT;
  real r = R0;
  initial $display("%s %s %f %0d", S0, S4, R2, I0);
endmodule
