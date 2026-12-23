module top(output logic [7:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [1:0][7:0] ini = '{default: 8'hA5};
    assign o[i] = ini[1];
  end
endmodule
