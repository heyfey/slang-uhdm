interface bif #(parameter int W = 8) (input logic clk);
  logic [W-1:0] d;
endinterface
module c (bif inp, output logic o);
  assign o = inp.d[0];
endmodule
module dut (input logic clk, output logic o);
  bif #(.W(16)) b (.clk(clk));
  c u (.inp(b), .o(o));
endmodule
