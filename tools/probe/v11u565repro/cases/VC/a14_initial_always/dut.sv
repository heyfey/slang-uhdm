// $unit:: calls: always_ff, initial, then an assignment, then a task
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module dut(input logic clk, input logic [5:0] a, output logic [5:0] z, output logic [5:0] y, output logic [5:0] x);
  always_ff @(posedge clk) z <= $unit::f(a);
  initial y = $unit::f(~a);
  assign x = $unit::f(a ^ 6'h1);
  task automatic t(output logic [5:0] o);
    o = $unit::f(a ^ 6'h2);
  endtask
endmodule
