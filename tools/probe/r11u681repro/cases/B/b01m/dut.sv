module top;
localparam int unsigned V[3] = '{3,5,4};
function static int unsigned M(int unsigned SRC[3], int unsigned ICNT);
    M = 0;
    for (int i = 0; i < ICNT; i++) begin
        if (SRC[i] > M) begin
            M = SRC[i];
        end
    end
endfunction
localparam int unsigned P = M(V, 3);
endmodule
module main;
top t1();
endmodule
