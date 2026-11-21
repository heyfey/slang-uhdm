// r11u500 TB: top module, body localparam, whole-Rhs `$bits(TP)`.
module dut #(parameter type TP = logic [4:0]) (output logic o);
  localparam int D = $bits(TP);
  assign o = '0;
endmodule
