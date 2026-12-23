// a $unit:: variable in an immediate assertion
logic [3:0] uv;
module dut(input logic [3:0] a);
  always_comb assert (a != $unit::uv);
endmodule
