`define X
module m (input [3:0] a, output logic [3:0] b);
    initial begin
`undef X b = a; #1;
    end
endmodule
