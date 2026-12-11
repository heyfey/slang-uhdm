module top(output logic [7:0] g);
  if (1) begin : gi
    logic [7:0] t [0:1];
    assign t = '{default: 'h70};
    assign g = t[1];
  end
endmodule
