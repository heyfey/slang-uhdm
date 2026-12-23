// $unit:: calls: a continuous assignment before a named block
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module dut(input logic [5:0] a, output logic [5:0] z, output logic [5:0] y);
  assign y = $unit::f(~a);
  always_comb begin : blk
    z = $unit::f(a);
  end
endmodule
