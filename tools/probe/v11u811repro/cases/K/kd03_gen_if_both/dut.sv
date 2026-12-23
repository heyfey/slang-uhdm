module dut(output logic [7:0] o);
  if (1) begin : g
    localparam logic [7:0] X = 8'h5A;
    localparam logic [7:0] T [3] = '{default: X};
    assign o = T[1];
  end
endmodule
