module dut_top #(parameter P = 2, Q = 3, parameter [3:0] H = 4'h1) (input [7:0] v, input [7:0] v2, input b, output o);
  function automatic [7:0] fz(input [7:0] x); fz = x + 1; endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    sz u1 (.d({2{1'b0}}), .q(o));
  end
endmodule
