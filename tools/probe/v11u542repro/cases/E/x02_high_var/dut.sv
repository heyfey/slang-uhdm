module dut (input logic [7:0] a, output logic [7:0] b);
  logic [7:0] v;
  logic [$high(v):0] w;
  assign v = a;
  assign w = v;
  assign b = w;
endmodule
