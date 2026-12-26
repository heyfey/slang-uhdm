typedef logic [7:0] t0;
typedef t0 t1 [1:0];
module top(input logic x, output logic signed [31:0] n, output logic w);
  function automatic int f(); return $bits(t1); endfunction
  assign n = f();
  assign w = x;
endmodule
