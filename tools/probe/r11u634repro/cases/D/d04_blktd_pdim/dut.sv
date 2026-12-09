module dut(output logic [3:0] y);
  if (1) begin : g
    typedef logic [1:0] be_t;
    be_t [1:0] be;
    assign be = '1;
    assign y = be;
  end
endmodule
