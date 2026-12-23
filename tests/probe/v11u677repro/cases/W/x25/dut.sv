module m #(parameter [7:0] P = 8'h00) (output logic o);
  assign o = 1'b0;
endmodule
module mid #(parameter [7:0] Q = 8'h00) (output logic [2:0] o);
  for (genvar k = 0; k < 3; k++) begin : g
    m #(.P({4'b1?0?, 4'h3})) u(.o(o[k]));
  end
endmodule
module top(output logic [5:0] o);
  mid a(.o(o[2:0]));
  mid b(.o(o[5:3]));
  if (1) begin : gi
    m #(.P({2{4'b?1x0}})) v(.o());
  end
endmodule
