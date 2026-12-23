module dut #(parameter int P = 1) (input logic [7:0] a, output logic [7:0] y);
  if (const'(P) == 1) begin : g
    assign y = a;
  end else begin : h
    assign y = ~a;
  end
endmodule
