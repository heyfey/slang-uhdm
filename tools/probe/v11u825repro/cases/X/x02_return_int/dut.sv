module top(output logic [31:0] o);
  function automatic int f(); return $size(int); endfunction
  assign o = f();
endmodule
