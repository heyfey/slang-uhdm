module dut (input logic [3:0] a, output logic [$clog2($bits(logic [15:0]))-1:0] p);
  assign p = a;
endmodule
