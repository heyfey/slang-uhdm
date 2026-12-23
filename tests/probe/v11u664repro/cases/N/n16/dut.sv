module child(wire [3:0] a);
endmodule
module dut(input logic [3:0] x);
  child u(x);
  child v(.a(x));
endmodule
