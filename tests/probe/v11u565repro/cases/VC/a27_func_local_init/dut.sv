// a $unit:: call in a module function's local initializer, then an assignment
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module dut(input logic [5:0] a, output logic [5:0] z, output logic [5:0] y);
  function automatic logic [5:0] g(logic [5:0] x);
    logic [5:0] t = $unit::f(x);
    return t;
  endfunction
  assign z = g(a);
endmodule
