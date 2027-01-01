`define A
module m (input [3:0] a, output logic [3:0] b);
    initial begin
`ifdef A	b = a; #1;
`endif
    end
endmodule
