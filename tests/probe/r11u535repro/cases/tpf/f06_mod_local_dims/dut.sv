module dut #(parameter type T = logic [7:0]) (input logic [15:0] d, output logic [15:0] y);
  T [1:0] v;
  assign v = d;
  assign y = v;
endmodule
