package p;
  reg [7:0] m [4];
endpackage
module dut (output logic o);
  initial foreach (p::m[i]) p::m[i] = 8'd0;
  assign o = 1'b0;
endmodule
