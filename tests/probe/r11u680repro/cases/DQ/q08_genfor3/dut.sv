module top(output logic [31:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [31:0] m [0:3];
    assign m = '{default: 32'h5};
    assign o[i] = m[0];
  end
endmodule
