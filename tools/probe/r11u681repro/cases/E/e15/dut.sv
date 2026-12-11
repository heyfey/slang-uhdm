module top;
typedef int unsigned RT[3];
function static RT A3();
   for (int i = 0; i < 3; i++) A3[i] = i + 3;
endfunction
localparam int unsigned W[3] = A3();
function static int unsigned M(int unsigned SRC[3]);
    if (SRC[1] > 2) M = 7; else M = 8;
endfunction
for (genvar g = 0; g < 3; g++) begin : gb
  localparam int unsigned P = M(W);
  logic [P-1:0] x;
end
endmodule
