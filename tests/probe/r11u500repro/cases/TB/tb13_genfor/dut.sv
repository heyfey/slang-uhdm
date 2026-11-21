// r11u500 TB: generate-for bounded by `$bits(TP)`.
module child #(parameter type TP = logic [1:0]) (input TP i, output logic o);
  logic [$bits(TP)-1:0] m;
  for (genvar j = 0; j < $bits(TP); j++) begin : g
    assign m[j] = i[j];
  end
  assign o = ^m;
endmodule
module dut(input logic [2:0] i, output logic o1, o2);
  child #(.TP(logic [2:0])) u1 (.i(i), .o(o1));
  child u2 (.i(i[1:0]), .o(o2));
endmodule
