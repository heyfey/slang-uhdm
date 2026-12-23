module top(input logic c, output logic [1:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    enum logic {A, B} s;
    assign s = c ? A : B;
    assign o[i] = s;
  end
endmodule
