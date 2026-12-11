package pk;
typedef int unsigned RT[3];
function automatic int unsigned M(int unsigned SRC[3]);
    if (SRC[1] > 2) M = 'h7; else M = 8'd8;
endfunction
endpackage
module top;
typedef int unsigned RT[3];
function static RT A3();
   for (int i = 0; i < 3; i++) A3[i] = i + 3;
endfunction
localparam int unsigned W[3] = A3();
localparam int unsigned P = pk::M(W);
endmodule
