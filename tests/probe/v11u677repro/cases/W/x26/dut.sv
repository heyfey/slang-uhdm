module m #(parameter [1:0][3:0] P = 8'h00) (output logic o);
  assign o = 1'b0;
endmodule
module top(output logic [2:0] o);
  for (genvar k = 0; k < 3; k++) begin : g
    m #(.P({4'b1?0?, 4'h3})) u(.o(o[k]));
  end
endmodule
