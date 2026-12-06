module leaf #(parameter type tag_t = logic, parameter type id_t = logic) (output logic [31:0] n);
  tag_t x;
  localparam int unsigned EB = $bits(x);
  assign n = EB;
  assign x = '0;
endmodule
module dut (output logic [31:0] n);
  leaf #(.tag_t(logic [43:0]), .id_t(logic [4:0])) u (.n(n));
endmodule
