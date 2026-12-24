module top(output logic [31:0] o);
  function automatic int f(); return $size(logic [5:0]) + 1; endfunction
  initial o = f();
endmodule
