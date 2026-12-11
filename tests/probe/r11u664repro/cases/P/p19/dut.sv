module child(b);
  output reg [3:0] b = 4'h9;
endmodule
module dut #(parameter P = 1) (output [3:0] o);
  if (P) begin : g
    child u(.b(o));
  end
endmodule
