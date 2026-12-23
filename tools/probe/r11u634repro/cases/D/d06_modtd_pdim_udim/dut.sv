module dut(output logic [3:0] y);
  typedef logic [1:0] be_t;
  if (1) begin : g
    be_t [1:0] be [2];
    assign be[0] = '1;
    assign be[1] = '0;
    assign y = be[0];
  end
endmodule
