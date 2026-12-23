`define XL 4
typedef logic [`XL/2-1:0] be_t;
module dut(output logic [7:0] y);
  if (1) begin : g
    be_t [1:0] be;
    assign be = '1;
    assign y = be;
  end
endmodule
