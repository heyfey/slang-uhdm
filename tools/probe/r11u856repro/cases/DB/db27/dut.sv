module top;
  reg c;
  integer i;
  initial begin
    fork : b
      disable b;
    join
  end
endmodule
