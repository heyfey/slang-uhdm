module top #(parameter int A = 1, parameter int B = 2) (output logic o [3]);
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam int J = i + 1;
    localparam bit H = J > A;
    assign o[i] = H;
  end
endmodule
