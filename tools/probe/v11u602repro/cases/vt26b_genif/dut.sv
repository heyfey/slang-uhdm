module top #(parameter int N = 2)(output logic o);
  if (N > 1) begin : gi
    localparam bit [1:-1] P = 3'b101;
    assign o = P[0];
  end
endmodule
