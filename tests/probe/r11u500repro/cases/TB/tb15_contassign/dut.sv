// r11u500 TB: `$bits(TP)` in a continuous assignment and a net range.
module child #(parameter type TP = logic [1:0]) (output logic [7:0] y);
  assign y = $bits(TP);
endmodule
module dut(output logic [7:0] y1, y2);
  child u1 (.y(y1));
  child #(.TP(logic [5:0])) u2 (.y(y2));
endmodule
