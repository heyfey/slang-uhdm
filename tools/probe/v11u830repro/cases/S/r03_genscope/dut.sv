module top (input logic a, output logic o);
  for (genvar i = 0; i < 2; i++) begin : g
    logic q;
    assign q = a;
  end
  assign o = g[ 0 ].q;
endmodule
