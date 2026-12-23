module top(output logic [63:0] o);
  always_comb begin
    o = 8'd3 << 4;
  end
endmodule
