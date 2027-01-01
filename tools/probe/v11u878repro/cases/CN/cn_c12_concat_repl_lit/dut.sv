module dut_top #(parameter P = 2, Q = 3) (input [7:0] v, input [7:0] v2, input b, output o);
  real rv = 1.5;
  real ru;
  wire [7:0] wv;
  function automatic [7:0] fz(input [7:0] x); fz = x + 1; endfunction
  sz u1 (.d({v[3:0], {4{1'b0}}}), .q(o));
endmodule
