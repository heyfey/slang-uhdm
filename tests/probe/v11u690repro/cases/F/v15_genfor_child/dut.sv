module child #(parameter int W = 3) (output logic o [W]);
  for (genvar i = 0; i < W; ++i) begin : g
    localparam bit H = i != 1;
    assign o[i] = H;
  end
endmodule
module top (output logic a [3], output logic b [2]);
  child #(.W(3)) u0(.o(a));
  child #(.W(2)) u1(.o(b));
endmodule
