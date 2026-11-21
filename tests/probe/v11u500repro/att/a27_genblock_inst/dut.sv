// v11u500 attack: instances with different overrides inside a generate loop and a generate if.
module leaf #(parameter type d_t = logic [1:0]) (output logic o);
  localparam int D = $bits(d_t);
  assign o = '0;
endmodule
module dut(output logic [2:0] o);
  for (genvar g = 0; g < 2; g++) begin : gl
    leaf #(.d_t(logic [g+2:0])) u (.o(o[g]));
  end
  if (1) begin : gi
    leaf u (.o(o[2]));
  end
endmodule
