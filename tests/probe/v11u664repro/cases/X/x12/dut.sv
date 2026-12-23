module child(inout wire [3:0] a);
endmodule
module dut(input logic [3:0] x);
  child u[2:0] (.a(x));
endmodule
