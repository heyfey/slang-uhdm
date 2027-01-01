module dut_top #(parameter P = 2, Q = 3) (input [7:0] v, input [7:0] v2, input b, output o);
  for (genvar i = 0; i < 3; i++) begin : g
    sz u1 (.d({2{i[0]}}), .q());
  end
endmodule
