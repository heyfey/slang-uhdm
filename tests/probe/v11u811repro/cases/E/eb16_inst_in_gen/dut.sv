module sub(output logic [7:0] o);
  localparam logic [7:0] T [3] = '{default: 8'h5A};
  assign o = 8'h0;
endmodule
module dut(output logic [7:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    sub u(.o(o[i]));
  end
endmodule
