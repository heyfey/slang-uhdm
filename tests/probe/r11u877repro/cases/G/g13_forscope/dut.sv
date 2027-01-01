module top #(parameter P = 1) (input logic a, output logic [1:0] b);
  for (genvar i = 0; i < 2; i++) begin : f
    logic c;
    always @(a) begin
      c = a;
    end
    if (P > 0) begin
      assign b[i] = c;
    end
  end
endmodule
