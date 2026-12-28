module top(output [10:0] o);
  reg ['d4 + 'b110 : 0] v;
  assign o = v;
endmodule
