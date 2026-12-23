module top(output logic [1:0][3:0] o);
  localparam logic [3:0] LP = 4'h5;
  if (1) begin : g
    assign o = '{default: LP};
  end
endmodule
