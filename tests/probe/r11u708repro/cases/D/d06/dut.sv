module leaf (input logic [2:0] a, output logic [2:0] o);
  assign o = a;
endmodule

module top (input logic [5:0] a_i, output logic [5:0] o_o);
  if (1) begin : gi
    leaf u (.a(a_i[0+:3]), .o(o_o[0+:3]));
  end
endmodule
