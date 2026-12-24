module top(output logic [31:0] o);
  function automatic int f(); f = $size(logic [4:0]); endfunction
  assign o = f();
endmodule
