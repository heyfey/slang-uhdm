module ch(output logic [7:0] o);
  logic [7:0] v [0:1];
  assign v = '{default: 'h11};
  assign o = v[0];
endmodule
module top(output logic [7:0] g [0:2]);
  for (genvar i = 0; i < 3; i++) begin : gl
    ch c(.o(g[i]));
  end
endmodule
