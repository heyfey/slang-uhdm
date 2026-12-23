module m #(parameter int W = 8) (output logic [W-1:0] o);
  if (1) begin : g
    assign o = {4'ha, 4'h5};
  end
endmodule
module dut (output logic [7:0] o);
  m u (.o(o));
endmodule
