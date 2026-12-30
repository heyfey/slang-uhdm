module top;
  class C #(int N = 1);
    task t();
      begin : tb
        begin : inner
          $display(N);
        end
        $my_t(N);
      end
    endtask
  endclass
  C #(1) c1;
  C #(2) c2;
endmodule
