module c #(parameter W = 4) (output logic [W-1:0] y);
  typedef logic [W/2-1:0] be_t;
  if (1) begin : g
    be_t [1:0] be;
    assign be = '1;
    assign y = be;
  end
endmodule
module dut(output logic [3:0] y);
  if (1) begin : p
    c #(.W(4)) u(y);
  end
endmodule
