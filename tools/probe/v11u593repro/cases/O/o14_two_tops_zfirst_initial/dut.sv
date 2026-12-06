program prg (input logic [3:0] i, output logic [3:0] o);
  initial $display(i);
endprogram
module ztop (input logic [3:0] x, output logic [3:0] y);
  prg uz (.i(x), .o(y));
endmodule
module atop (input logic [3:0] x, output logic [3:0] y);
  prg ua (.i(x), .o(y));
endmodule
