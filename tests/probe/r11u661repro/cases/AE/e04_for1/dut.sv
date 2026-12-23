module top(input logic c, output logic [0:0] o);
  for (genvar i = 0; i < 1; i++) begin : g
    enum logic {A, B} s;
    assign s = c ? A : B;
    assign o[i] = s;
  end
endmodule
