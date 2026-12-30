package p;
  class C #(int N = 1);
    task t();
      begin : tb
        localparam int L = N + 1;
        $my_t(L);
      end
    endtask
  endclass
endpackage
module top;
  p::C #(1) c1;
  p::C #(2) c2;
endmodule
