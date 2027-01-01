`define A
module m;
  integer num;
  initial begin
`ifdef A	$display("1A"); num = 1;
`endif
  end
endmodule
