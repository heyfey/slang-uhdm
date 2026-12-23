module dut #(parameter W = 2, parameter N = 1) (output logic [2*(W+N)-1:0] y);
  typedef logic [W+N-1:0] be_t;
  if (1) begin : g
    be_t [1:0] be;
    assign be = '1;
    assign y = be;
  end
endmodule
