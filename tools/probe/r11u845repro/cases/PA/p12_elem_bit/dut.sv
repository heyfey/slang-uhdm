module sub(input bit [31:0] data [3:0]);
endmodule

module top;
  sub u0(.data('{default:'0}));
endmodule
