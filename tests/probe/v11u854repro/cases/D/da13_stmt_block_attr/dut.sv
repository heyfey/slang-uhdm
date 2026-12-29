module top(input logic clk, input logic i, output logic q);
  always_ff @(posedge clk) begin : blk
    (* keep *)
    logic a;
    a = i;
    q <= a;
  end
endmodule
