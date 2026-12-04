module dut(input logic [3:0] a, output logic [3:0] y);
  let twice(x) = x + x;
  assign y[1:0] = twice(a[1:0]);
  assign y[3:2] = 2'b0;
endmodule
