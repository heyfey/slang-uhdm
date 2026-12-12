interface ifc;
  logic o [3];
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit H = i == 1;
    assign o[i] = H;
  end
endinterface
module top (output logic o);
  ifc u();
  assign o = u.o[1];
endmodule
