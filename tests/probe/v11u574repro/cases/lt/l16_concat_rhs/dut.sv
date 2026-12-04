module dut(input logic [3:0] a, output logic [7:0] y);
  let twice(x) = x + x;
  assign y = {twice(a), a};
endmodule
