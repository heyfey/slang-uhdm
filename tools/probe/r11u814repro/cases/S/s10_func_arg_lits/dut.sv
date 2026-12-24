module mid #(parameter P = 3) (input b, output [15:0] o);
  function automatic [15:0] f(input [15:0] x);
    return x;
  endfunction
  assign o = f({2'b10, 1'b0});
endmodule

module top(input b, output [15:0] o);
  mid #(.P(8)) m(b, o);
endmodule
