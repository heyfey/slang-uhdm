module dut #(parameter logic P = 1'b1) (input logic a, output wire y);
  and g(y, a, P);
endmodule
