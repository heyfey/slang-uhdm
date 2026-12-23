module dut(output logic [7:0] o [2]);
  localparam logic [7:0] X = 8'h5A;
  for (genvar i = 0; i < 2; i++) begin : g
    localparam logic [7:0] T [3] = '{default: X};
    assign o[i] = T[1];
  end
endmodule
