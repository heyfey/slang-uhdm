// $unit::T variables in a module function, a task and the module body
typedef logic [3:0] w_t;
module dut(input logic [3:0] a, output logic [3:0] z, output logic [3:0] y);
  $unit::w_t v;
  function automatic $unit::w_t g($unit::w_t x);
    $unit::w_t t;
    t = x ^ 4'h3;
    return t;
  endfunction
  task automatic tk(input $unit::w_t x, output $unit::w_t o);
    $unit::w_t q;
    q = x;
    o = q;
  endtask
  assign v = a;
  assign z = g(v);
  initial tk(a, y);
endmodule
