`define BW(V) $bits``(V)
module top(output int y);
  logic [5:0] vvvvvv;
  assign y = `BW(vvvvvv) + `BW(vvvvvv);
endmodule
