module dut (input logic clk, a, b, output logic y);
  let both(x, z) = x && z;
  assign y = both(a, b);
  property p1; @(posedge clk) a |-> ##1 b; endproperty
  ap: assert property (p1);
  always_ff @(posedge clk) assert (y == (a & b));
endmodule
