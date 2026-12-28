module ndffnsnr ( d, q );
    parameter s=2;
    parameter l=1;
    input [s-1:l] d;
    output [s-1:l] q;
    assign q = d;
endmodule
module top(input [3:0] a, output [3:0] b);
  ndffnsnr #(4) u (.d(a), .q(b));
  defparam u.l = 0;
endmodule
