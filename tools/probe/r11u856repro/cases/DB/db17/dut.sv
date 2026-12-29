module top;
  reg c;
  integer i;
  initial begin : b
    #1 begin disable b; end
  end
endmodule
