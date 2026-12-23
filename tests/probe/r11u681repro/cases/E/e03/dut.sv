module top;
typedef int unsigned RT[3];
function static RT A3();
   for (int i = 0; i < 3; i++) A3[i] = i + 3;
endfunction
localparam int unsigned W[3] = A3();
function static int unsigned M(int unsigned SRC[3]);
    M = 0;
    for (int i = 0; i < 3; i++) if (SRC[i] > M) M = SRC[i];
endfunction
localparam int unsigned P = M(W);
endmodule
