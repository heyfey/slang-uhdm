// $unit:: calls in a concurrent assertion after a continuous assignment
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module dut(input logic clk, input logic [5:0] a, output logic [5:0] z);
  assign z = $unit::f(a);
  ap: assert property (@(posedge clk) $unit::f(~a) != 6'h3f);
endmodule
