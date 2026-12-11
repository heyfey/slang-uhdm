module top(output logic [71:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [8:0][7:0] p;
    assign p = '{default: 8'hA5};
    assign o[i] = p;
  end
endmodule
