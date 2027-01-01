`define DS(n) ``n``_w = i;
module m (input [3:0] i);
    logic [3:0] x_w;
    always_comb begin
        `DS(x)
    end
endmodule
