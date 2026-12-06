package p;
  class C;
    task t(int x);
      int r;
      r = x;
      if (r > 0) begin
        string m;
        m = "x";
      end
    endtask
  endclass
endpackage
module dut;
  p::C c;
  initial begin c = new; c.t(1); end
endmodule
