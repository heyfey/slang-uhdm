module top(output logic [31:0] o);
  function automatic int f(); int r; r = $size(logic [4:0]); return r; endfunction
  always_comb o = f();
endmodule
