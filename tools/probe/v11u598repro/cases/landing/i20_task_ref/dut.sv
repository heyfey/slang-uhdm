package p;
class c;
  int r;
  virtual task t(ref int x, input int k);
    for (int i = 0; i < 2; i++) begin int cur; cur++; x = cur; end
  endtask
endclass
endpackage
module top; endmodule
