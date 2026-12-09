module dut(output logic [7:0] y);
  typedef logic [1:0] be_t;
  if (1) begin : g
    be_t [1:0][1:0] be;
    assign be = '1;
    assign y = be;
  end
endmodule
