module top(output logic [31:0] o);
  function automatic int f(); int r; r = $size(logic [5:0]); return r; endfunction
  initial o = f();
endmodule
