module top(input logic a, output logic y);
  logic t;
  generate
    initial t = 1'b0;
    initial begin
      $display("x");
    end
    final $display("done");
    assign y = a;
  endgenerate
endmodule
