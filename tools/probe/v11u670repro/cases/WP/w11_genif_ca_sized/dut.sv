module top(output logic [71:0] a);
  if (1) begin : gi
    assign a = '{default: 1'b1};
  end
endmodule
