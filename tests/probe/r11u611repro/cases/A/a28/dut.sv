module dut #(parameter type b_t = logic [4:0]) (input logic [4:0] x, output logic [4:0] y);
  b_t v;
  assign v = x;
  assign y = v;
endmodule
