module ch(output logic [7:0] o);
  logic [1:0][3:0] cv = '{default: 4'hC};
  assign o = cv;
endmodule
module top(output logic [7:0] g [0:2]);
  for (genvar i = 0; i < 3; i++) begin : gl
    ch c(.o(g[i]));
  end
endmodule
