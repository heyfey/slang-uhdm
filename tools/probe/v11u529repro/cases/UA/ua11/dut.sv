module top(output logic o1, output logic [3:0] o2);
  localparam bit B = ('shFFFFFFFF == -1);
  generate
    if ('shFFFFFFFF < 0) begin : g1
      assign o1 = 1'b1;
    end else begin : g0
      assign o1 = 1'b0;
    end
  endgenerate
  assign o2 = B ? 4'h5 : 4'hA;
endmodule
