module top;
  reg c;
  integer i;
  initial begin
    fork : b
      #1 disable b;
    join
  end
endmodule
