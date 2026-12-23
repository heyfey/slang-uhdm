package p;
  class k;
    extern function new();
  endclass
  function k::new();
    int c;
    c = 1;
  endfunction
endpackage
import p::*;
module adder (
    input clk,
    input [7:0] a,
    output reg [8:0] c
);
    always @ (posedge clk) begin
        c <= a + 1;
    end
endmodule
