// $unit:: calls: a named block before a continuous assignment
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module dut(input logic [5:0] a, output logic [5:0] z, output logic [5:0] y);
  always_comb begin : blk
    z = $unit::f(a);
  end
  assign y = $unit::f(~a);
endmodule
