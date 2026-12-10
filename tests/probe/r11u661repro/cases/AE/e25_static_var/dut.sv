module top(input logic c, output logic o);
  if (1) begin : g
    var enum logic {A, B} s;
    assign s = c ? A : B;
    assign o = s;
  end
endmodule
