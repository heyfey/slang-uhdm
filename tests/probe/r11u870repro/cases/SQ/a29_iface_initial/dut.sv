interface ifc;
  int x, y;
  initial begin
    randsequence(main) main : { x = 1; }; endsequence
    y = 2;
  end
endinterface
module top;
  ifc u();
endmodule
