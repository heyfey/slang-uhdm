module top #(parameter P = 1) (input logic a, output logic [1:0] b);
  logic c;
  always @(a)
    if (a) begin
      c = 1;
    end
    else begin
      c = 0;
    end
  for (genvar i = 0; i < 2; i++) begin
    assign b[i] = a;
  end
endmodule
