module leaf (input logic [2:0] a, output logic [2:0] o);
  assign o = a;
endmodule

module top (input logic [5:0] a_i, output logic [5:0] o_o);
  for (genvar g = 0; g < 2; g++) begin : gg
    leaf u (.a(a_i[g*3+2:g*3]), .o(o_o[g*3+2:g*3]));
  end
endmodule
