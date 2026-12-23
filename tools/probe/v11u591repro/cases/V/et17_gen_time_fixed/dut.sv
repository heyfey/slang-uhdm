module dut(output logic [63:0] o);
  if (1) begin : g
    time a [2] = '{4'h1, 4'h2};
  end
  assign o = 0;
endmodule
