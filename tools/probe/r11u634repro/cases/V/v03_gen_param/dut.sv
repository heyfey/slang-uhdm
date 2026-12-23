module dut #(parameter W = 2) (output logic [2*W-1:0] y);
  typedef logic [W:0] be_t;
  if (1) begin : g
    be_t [1:0] be;
    assign be = '1;
    assign y = be;
  end
endmodule
