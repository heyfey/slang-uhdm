module c #(parameter int W = 2) (output logic [2*W-1:0] y);
  typedef logic [W-1:0] be_t;
  if (1) begin : g
    be_t [1:0] be;
    assign be = '1;
    assign y = be;
  end
endmodule
module dut(output logic [3:0] y, output logic [7:0] z);
  c #(.W(2)) u0(y);
  c #(.W(4)) u1(z);
endmodule
