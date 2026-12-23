package q;
  localparam int P = 5;
endpackage
function int f(); f = q::P; endfunction
module dut (output int a);
  assign a = f();
endmodule
