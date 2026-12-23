module src #(parameter int SW = 4) (output logic [SW-1:0] xo);
  assign xo = '1;
endmodule
module top #(parameter int HB = 3) (output logic [7:0] bus);
  if (HB > 0) begin : gx
    src #(.SW(HB+1)) uq(.xo(bus[HB:0]));
  end
endmodule
