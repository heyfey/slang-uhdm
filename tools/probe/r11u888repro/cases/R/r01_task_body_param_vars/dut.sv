module t;
  task tk;
    input [3:0] l;
    parameter n = 4;
    reg [n-1:0] b;
    integer i;
    b = l;
  endtask
endmodule
