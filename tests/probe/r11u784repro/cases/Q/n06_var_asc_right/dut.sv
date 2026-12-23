// pass 784 grid Q: a module variable with an ascending range `[1:5]` and `$right`
module dut (output logic [7:0] o);
  logic [3:0] a [1:5];
  wire [7:0] w = $right(a);
  assign o = w;
endmodule
