module dut_top #(parameter P = 2, Q = 3, parameter [3:0] H = 4'h1) (input [7:0] v, input [7:0] v2, input b, output o);
  function automatic [7:0] fz(input [7:0] x); fz = x + 1; endfunction
  if (P > 1) begin : g
    sz u1 (.d(v[P:0]), .q(o));
  end
endmodule
