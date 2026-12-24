interface bi #(parameter int PN = 2) ();
  if (1) begin : g
    logic [63:0] w;
    assign w = PN << 1;
  end
endinterface
module top (output logic o);
  bi b ();
  assign o = 1'b0;
endmodule
