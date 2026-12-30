package p;
  class C #(int N = 1);
    task t();
      begin : tb
        $my_t(N);
      end
    endtask
  endclass
endpackage
module top;
  p::C #(1) c1;
  p::C #(2) c2;
endmodule
