module dut #(parameter [1:0] A = 1) (output [2:0] w);
  function automatic logic [1:0] f(logic [1:0] x); return x; endfunction
  assign w = {f(A), 1'b0};
endmodule
