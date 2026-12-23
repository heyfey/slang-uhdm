module child(b);
  output reg b = 1;
endmodule
module dut #(parameter P = 1) (output o);
  if (P) begin : g
    child u(.b(o));
  end
endmodule
