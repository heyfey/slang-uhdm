module m(input logic a, output logic o);
  assign o = a;
  if (1) begin : g
    $info;
  end
endmodule
