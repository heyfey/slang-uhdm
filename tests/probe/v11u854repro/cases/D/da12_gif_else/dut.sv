module top #(parameter int P = 0) (input logic clk, input logic i, output logic q);
  if (P == 1) begin : g1
    assign q = i;
  end
  else begin : g2
    (* keep *)
    logic a;
    always_ff @(posedge clk) a <= i;
    assign q = a;
  end
endmodule
