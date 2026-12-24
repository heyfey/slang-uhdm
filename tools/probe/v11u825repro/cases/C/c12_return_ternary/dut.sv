module top(output logic [31:0] o);
  function automatic int f(input int a); return a ? $size(logic [4:0]) : 0; endfunction
  assign o = f(1);
endmodule
