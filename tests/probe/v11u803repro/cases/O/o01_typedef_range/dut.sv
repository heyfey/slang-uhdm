`define TD(W, n) typedef logic [W``-1:0] n``_t
module top(output logic [3:0] y);
  `TD(4, nib);
  nib_t v;
  assign v = 4'h5;
  assign y = v;
endmodule
