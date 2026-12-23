module dut #(parameter logic [5:0] P = 0) (
  input  logic [$bits(P):0] a,
  output logic [$bits(P):0] b);
  assign b = a;
endmodule
