module sub(input logic c, output logic o);
  if (1) begin : g
    enum logic {A, B} s;
    assign s = c ? A : B;
    assign o = s;
  end
endmodule
module top(input logic c, output logic [1:0] o);
  for (genvar i = 0; i < 2; i++) begin : q
    sub u(.c(c), .o(o[i]));
  end
endmodule
