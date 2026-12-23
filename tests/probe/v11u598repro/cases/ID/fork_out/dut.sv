package p;
class c;
  int r;
  virtual task f(int j, int k);
    begin int cur; for (int i = 0; i < 2; i++) fork cur++; join end
  endtask
endclass
endpackage
module top; endmodule
