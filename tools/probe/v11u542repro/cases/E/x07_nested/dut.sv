module dut #(parameter logic [15:0] P = 0) (input logic [4:0] a, output logic [4:0] b);
  logic [$clog2($bits(P)):0] w;
  assign w = a;
  assign b = w;
endmodule
