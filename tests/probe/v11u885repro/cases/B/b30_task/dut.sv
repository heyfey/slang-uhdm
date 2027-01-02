module top(input [7:0] a, input [7:0] b, output [7:0] o);
  task tk;
    begin : blk
      reg [7:0] t;
      t = 8'd5;
    end
  endtask
  initial tk;
  assign o = a;
endmodule
