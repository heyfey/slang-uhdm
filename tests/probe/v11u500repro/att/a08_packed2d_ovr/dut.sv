// v11u500 attack: override by packed arrays of other widths and dimensions.
module leaf #(parameter type d_t = logic [7:0]) (output logic o);
  localparam int D = $bits(d_t);
  assign o = '0;
endmodule
module dut(output logic o1, o2, o3);
  leaf #(.d_t(logic [15:0])) u1 (.o(o1));
  leaf #(.d_t(logic [1:0][3:0])) u2 (.o(o2));
  leaf #(.d_t(bit [2:0][1:0][4:0])) u3 (.o(o3));
endmodule
