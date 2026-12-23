module sub;
typedef int unsigned RT[3];
function static RT A3();
   for (int i = 0; i < 3; i++) A3[i] = i + 3;
endfunction
localparam int unsigned W[3] = A3();
function automatic int unsigned M(int unsigned SRC[3]);
    if (SRC[1] > 2) M = 7; else M = 8;
endfunction
localparam int unsigned P = M(W);
endmodule
module top;
sub u1();
sub u2();
for (genvar g = 0; g < 3; g++) begin : gb
  sub u();
end
if (1) begin : gi
  sub u();
end
endmodule
