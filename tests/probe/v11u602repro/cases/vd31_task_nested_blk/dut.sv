module top(output int o);
  task automatic tk(output int r);
    begin : outer
      begin : inner
        int la [2:-1];
        la[0] = 1;
        r = la[0];
      end
    end
  endtask
  initial tk(o);
endmodule
