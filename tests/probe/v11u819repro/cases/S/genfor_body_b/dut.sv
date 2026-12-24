module top #(parameter int PN = 2) (output logic o);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [63:0] w;
    assign w = PN << 1;
  end
  assign o = 1'b0;
endmodule
