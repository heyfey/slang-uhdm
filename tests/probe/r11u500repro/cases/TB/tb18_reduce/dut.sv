// r11u500 TB: conditional over `$bits(TP)`.
module child #(parameter type TP = logic [1:0]) (output logic o);
  localparam int A = ($bits(TP) > 2) ? 7 : 3;
  localparam int B = $bits(TP) + $bits(logic [3:0]);
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  child u1 (.o(o1));
  child #(.TP(logic [3:0])) u2 (.o(o2));
endmodule
