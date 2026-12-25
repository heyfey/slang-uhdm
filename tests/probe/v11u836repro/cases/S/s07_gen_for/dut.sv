module top(input logic [1:0] a, output logic [1:0] y);
  (* k = "v" *) for (genvar i = 0; i < 2; i++) begin : g
    assign y[i] = a[i];
  end
endmodule
