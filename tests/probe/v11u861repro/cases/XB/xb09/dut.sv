module top;
  class C;
    task t();
      begin : tb
        int k;
        k = 1;
        $my_t(k);
      end
    endtask
  endclass
  C c;
endmodule
