// a $unit:: call from a program only
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
program pg(input logic [5:0] a);
  logic [5:0] q;
  initial q = $unit::f(a);
endprogram
module dut(input logic [5:0] a);
  pg p(.a(a));
endmodule
