module top(output logic [71:0] a);
  if (1) begin : gi
    assign a = '{default: 'h1};
  end
endmodule
