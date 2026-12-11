module child(b);
  output reg [3:0] b = 4'h9;
endmodule
module dut(output [3:0] o);
  child u(.b(o));
endmodule
