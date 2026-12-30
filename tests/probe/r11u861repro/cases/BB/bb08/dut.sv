package p;
  class c;
    task t();
      begin : outer
        $my_t;
        begin : inner
          $display;
        end
      end
    endtask
  endclass
endpackage
module top;
endmodule
