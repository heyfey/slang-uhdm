`define BW(V) bits``(V)
  function automatic int bits(logic [5:0] a); return 6; endfunction
module top(output int y);
  logic [5:0] v;
  assign y = `BW(v);
endmodule
