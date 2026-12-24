module top(output logic [31:0] o);
  function automatic int f(); int r; r = $high(logic [4:0]); return r; endfunction
  assign o = f();
endmodule
