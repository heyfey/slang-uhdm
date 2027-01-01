module dut_top #(parameter P = 2, Q = 3, parameter S = "ULTRA") (input [7:0] v, input [7:0] v2, input b, output o);
  real rv = 1.5;
  real ru;
  wire [7:0] wv;
  function automatic [7:0] fz(input [7:0] x); fz = x + 1; endfunction
  localparam [40:1] SR = S;
  localparam [7:0] IR = P;
  sz u1 (.d(v[4-1]), .q(o));
endmodule
