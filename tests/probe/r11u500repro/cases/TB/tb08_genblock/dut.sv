// r11u500 TB: generate-block localparam reading the module's type parameter.
module child #(parameter type TP = logic [1:0]) (output logic o);
  if (1) begin : g
    localparam int G1 = (1 << $bits(TP));
    localparam int G2 = $bits(TP);
  end
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  child u1 (.o(o1));
  child #(.TP(logic [3:0])) u2 (.o(o2));
endmodule
