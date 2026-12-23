// $unit:: calls in a module and in its generate block
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module dut(input logic [5:0] a, output logic [5:0] z, output logic [5:0] y);
  assign y = $unit::f(~a);
  if (1) begin : g
    assign z = $unit::f(a);
  end
endmodule
