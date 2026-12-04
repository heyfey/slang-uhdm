// $unit:: calls in a module task and a module function (both subroutines)
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module dut(input logic [5:0] a, output logic [5:0] z);
  task automatic t(output logic [5:0] o);
    o = $unit::f(a ^ 6'h2);
  endtask
  function automatic logic [5:0] g(logic [5:0] x);
    return $unit::f(x);
  endfunction
  assign z = g(a);
endmodule
