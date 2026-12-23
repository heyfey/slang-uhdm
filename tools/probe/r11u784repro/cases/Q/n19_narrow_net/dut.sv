// pass 784 grid Q: n01 with a net narrower than the bound's value (`wire [1:0]`, `$high` of `[9]` is 8)
module dut (input logic [3:0] a [9], output logic [1:0] o);
  wire [1:0] w = $high(a);
  assign o = w;
endmodule
