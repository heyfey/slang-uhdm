module m(input logic [7:0] a [1:0], b, output logic [7:0] y);
  if ($size(b) == 8) begin : g
    assign y = a[0];
  end else begin : h
    assign y = a[1];
  end
endmodule
