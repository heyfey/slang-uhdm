module dut_top #(parameter P = 2, Q = 3, parameter [3:0] H = 4'h1) (input [7:0] v, input [7:0] v2, input b, output o);
  function automatic [7:0] fz(input [7:0] x); fz = x + 1; endfunction
  sz u1 ({v[3:0], {4{1'b0}}}, o);
endmodule
