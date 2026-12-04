// a $unit:: call inside a module function
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module dut(input logic [5:0] a, output logic [5:0] z);
  function automatic logic [5:0] g(logic [5:0] x);
    return $unit::f(x);
  endfunction
  assign z = g(a);
endmodule
