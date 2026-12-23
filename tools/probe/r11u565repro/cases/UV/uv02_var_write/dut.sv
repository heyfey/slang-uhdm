// a $unit:: variable written
logic [5:0] uv;
module dut(input logic [5:0] a);
  always_comb $unit::uv = a;
endmodule
