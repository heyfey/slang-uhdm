// r11u500 TB: `$bits(id_t)` as a child's OVERRIDE actual (Surelog 50948bba62).
module leaf #(parameter int W = 1) (output logic [W-1:0] o);
  assign o = '0;
endmodule
module mid #(parameter type id_t = logic [1:0]) (output logic o);
  logic [$bits(id_t)-1:0] w;
  leaf #(.W($bits(id_t))) l (.o(w));
  assign o = ^w;
endmodule
module dut(output logic o1, o2);
  mid m1 (.o(o1));
  mid #(.id_t(logic [4:0])) m2 (.o(o2));
endmodule
