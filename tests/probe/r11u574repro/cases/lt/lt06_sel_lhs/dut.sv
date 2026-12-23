module dut(input logic [3:0] a, output logic [7:0] f);
  let twice(v) = v + v;
  assign f[3:0] = twice(a);
  assign f[7:4] = 4'd0;
endmodule
