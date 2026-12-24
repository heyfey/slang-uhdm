module top(output logic [31:0] o);
  function automatic int f(); return $high(logic [4:0]); endfunction
  assign o = f();
endmodule
