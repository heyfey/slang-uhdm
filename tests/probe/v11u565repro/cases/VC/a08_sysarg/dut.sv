// a $unit:: call as an argument of a system task, then an assignment
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module dut(input logic [5:0] a, output logic [5:0] z);
  initial $display("%d", $unit::f(a));
  assign z = $unit::f(~a);
endmodule
