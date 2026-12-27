`define FD function automatic int x(int a); return a; endfunction function automatic int i(int a); return a + 1; endfunction
module top(output logic [7:0] o);
  function automatic int j0(int a); return a; endfunction
  function automatic int x(int a); return a; endfunction function automatic int i(int a); return a + 1; endfunction
  function automatic int j(int a); return a; endfunction
  assign o = 8'(j0(1) + x(1) + i(1) + j(1));
endmodule
