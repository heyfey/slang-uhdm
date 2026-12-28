module top (input logic clk, a, b, c, input logic [1:0] e);
  property p;
    @(posedge clk) case (e) 2'd0, 2'd1: a |-> b; 2'd2: b; default: c; endcase
  endproperty
  assert property (p);
endmodule
