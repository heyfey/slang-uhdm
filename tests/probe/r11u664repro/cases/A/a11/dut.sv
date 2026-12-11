module child([5:0] x, wire y);
endmodule
module dut #(parameter P = 1) (input [5:0] x, inout y);
  if (P) begin : g
    child u(.x(x), .y(y));
  end
endmodule
