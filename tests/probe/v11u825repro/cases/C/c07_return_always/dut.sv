module top(output logic [31:0] o);
  function automatic int f(); return $size(logic [4:0]); endfunction
  always_comb o = f();
endmodule
