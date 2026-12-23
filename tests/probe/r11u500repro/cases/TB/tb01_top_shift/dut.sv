// r11u500 TB: top module, body localparam, `1 << $bits(TP)`, TP at its default.
module dut #(parameter type TP = logic [1:0]) (output logic o);
  localparam int D = (1 << $bits(TP));
  assign o = '0;
endmodule
